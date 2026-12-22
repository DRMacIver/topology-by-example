"""Validate research witness expressions before the permissive row evaluator runs."""
from .content import Content, Expr, axiom_closure


class ConditionalRecipe(ValueError):
    """A recipe depends on a space requiring additional axioms."""


def validate_unconditional_recipe(content: Content, expr: Expr) -> None:
    """Validate a recipe without additional axioms."""
    validate_recipe(content, expr)


def validate_recipe(content: Content, expr: Expr, assume=(), *, _done: set[str] | None = None,
                    _axioms: frozenset[str] | None = None) -> None:
    """Require valid operators, arities and operands under the stated axioms.

    Named constructions are expanded for validation, including their transitive axiom
    requirements. This validates existence of the recipe, not completeness of its row.
    """
    axioms = _axioms if _axioms is not None else (axiom_closure(content, assume) if assume else frozenset())
    spaces = content.spaces
    if isinstance(expr, str):
        if _done is not None and expr in _done:
            return
        sp = spaces.get(expr)
        if sp is not None and sp.operator is None:
            if not sp.requires or set(sp.requires) <= axioms:
                if _done is not None:
                    _done.add(expr)
                return
            raise ConditionalRecipe(f"conditional seed: {expr}")
    visiting: set[str] = set()
    done = _done if _done is not None else set()
    operators = content.operators

    def visit(e):
        if isinstance(e, str):
            if e in done:
                return
            sp = spaces.get(e)
            if sp is None:
                raise ValueError(f"unknown space: {e}")
            if e in visiting:
                raise ValueError(f"cyclic construction: {e}")
            if sp.requires and not set(sp.requires) <= axioms:
                raise ConditionalRecipe(f"conditional seed: {e}")
            visiting.add(e)
            if sp.operator is not None:
                visit((sp.operator, sp.args))
            visiting.remove(e)
            done.add(e)
            return
        name, args = e
        op = operators.get(name)
        if op is None or op.stub:
            raise ValueError(f"unknown or stub operator: {name}")
        if len(args) != op.arity:
            raise ValueError(f"{name} expects {op.arity} arguments, got {len(args)}")
        for arg in args:
            visit(arg)

    visit(expr)
