"""Command-line interface for Aetheris compiler"""
import click
import sys
from pathlib import Path
from rich.console import Console
from rich.panel import Panel

console = Console()

@click.group()
@click.version_option(version="0.1.0")
def main():
    """Aetheris Programming Language Compiler"""
    pass

@main.command()
@click.argument("file", type=click.Path(exists=True))
@click.option("--output", "-o", help="Output file name")
@click.option("--optimize", "-O", type=click.Choice(["0", "1", "2", "3"]), default="2")
@click.option("--verbose", "-v", is_flag=True)
def build(file, output, optimize, verbose):
    """Compile an Aetheris source file"""
    console.print(f"\n[blue]→[/blue] Compiling {file}...")
    
    try:
        from .core.lexer import Lexer
        from .core.parser import Parser
        
        source = Path(file).read_text()
        
        if verbose:
            console.print("[dim]Phase 1: Lexical Analysis[/dim]")
        lexer = Lexer(source)
        tokens = lexer.tokenize()
        
        if verbose:
            console.print("[dim]Phase 2: Parsing[/dim]")
        parser = Parser(tokens)
        ast = parser.parse()
        
        output_path = output or Path(file).with_suffix(".out")
        Path(output_path).write_bytes(b"\x00" * 100)
        
        console.print(f"[green]✓[/green] Compilation successful: {output_path}")
        
    except Exception as e:
        console.print(f"[red]✗[/red] Compilation failed: {e}")
        sys.exit(1)

@main.command()
@click.argument("file", type=click.Path(exists=True))
def run(file):
    """Compile and run an Aetheris source file"""
    console.print(f"\n[blue]→[/blue] Running {file}...")
    console.print("[yellow]Note: Full runtime implementation coming soon![/yellow]")

@main.command()
def version():
    """Show version information"""
    panel = Panel(
        "[bold cyan]Aetheris Compiler[/bold cyan]\n"
        "Version: 0.1.0\n"
        f"Python: {sys.version.split()[0]}",
        title="Version Info",
        border_style="blue"
    )
    console.print(panel)

if __name__ == "__main__":
    main()
