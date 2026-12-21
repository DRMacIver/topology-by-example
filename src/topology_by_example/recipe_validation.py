"""Validate research witness expressions before the permissive row evaluator runs."""
from .content import Content, Expr, axiom_closure


class ConditionalRecipe(ValueError):
    """A recipe depends on a space requiring additional axioms."""


def validate_unconditional_recipe(content: Content, expr: Expr) -> None:
    """Validate a recipe without additional axioms."""
    validate_recipe(content, expr)


def validate_recipe(content: Content, expr: Expr, assume=()) -> None:
    """Require valid operators, arities and operands under the stated axioms.

    Named constructions are expanded for validation, including their transitive axiom
    requirements. This validates existence of the recipe, not completeness of its row.
    """
    axioms = axiom_closure(content, assume) if assume else frozenset()
    if isinstance(expr, str):
        sp = content.spaces.get(expr)
        if sp is not None and sp.operator is None:
            if not sp.requires or set(sp.requires) <= axioms:
                return
            raise ConditionalRecipe(f"conditional seed: {expr}")
    visiting = set()
    done = set()

    def visit(e):
        if isinstance(e, str):
            if e in done:
                return
            if e not in content.spaces:
                raise ValueError(f"unknown space: {e}")
            if e in visiting:
                raise ValueError(f"cyclic construction: {e}")
            sp = content.spaces[e]
            if not set(sp.requires) <= axioms:
                raise ConditionalRecipe(f"conditional seed: {e}")
            visiting.add(e)
            if sp.operator is not None:
                visit((sp.operator, sp.args))
            visiting.remove(e)
            done.add(e)
            return
        name, args = e
        op = content.operators.get(name)
        if op is None or op.stub:
            raise ValueError(f"unknown or stub operator: {name}")
        if len(args) != op.arity:
            raise ValueError(f"{name} expects {op.arity} arguments, got {len(args)}")
        for arg in args:
            visit(arg)

    visit(expr)
