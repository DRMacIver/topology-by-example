"""Render Lean checks for the order rules and direct cardinal computations."""
from . import cardinals as cf


def term(key: str, space: str = "X") -> str:
    if key in cf.CONSTANTS:
        return f"({cf.CONSTANTS[key]} : Cardinal)"
    if key == "size":
        return f"Cardinal.mk {space}"
    return f"{cf.NS}{key} {space}"


def checks(c) -> list[str]:
    """Reconstruct statements from their endpoints, independently of the proof names."""
    from .content_lean import _expr, _required_binders, _wrap

    lines = ["", "section", "variable {X : Type u} [TopologicalSpace X]", ""]
    for pid, bridge in cf.BRIDGES.items():
        domain = f" [{_expr(c, bridge.domain, 'X')}]" if bridge.domain else ""
        lines.extend([f"-- {pid}",
                      f"example{domain} : {term(bridge.left)} {bridge.op} {term(bridge.right)} ↔",
                      f"    ({_expr(c, pid, 'X')}) := {bridge.proof}", ""])
    for rule in cf.RULES:
        guard = ""
        args = []
        if rule.guard == "closed-discrete-continuum":
            guard = f" (h : {_expr(c, rule.guard, 'X')})"
            args.append("h")
        elif rule.guard:
            guard = f" [{_expr(c, rule.guard, 'X')}]"
        for i, (a, b) in enumerate(rule.needs):
            guard += f" (h{i} : {term(a)} ≤ {term(b)})"
            args.append(f"h{i}")
        lines += [f"example{guard} : {term(rule.left)} ≤ {term(rule.right)} :=",
                  f"  {cf.NS}{rule.theorem} {' '.join(args) or 'X'}", ""]
    lines += ["example {κ : Cardinal.{u}} (h : ℵ₀ ≤ κ) (hX : #X ≤ κ) :",
              f"    {term('card')} ≤ κ := max_le h hX",
              f"example (h : ℵ₀ < {term('card')}) : {term('card')} ≤ #X := by",
              f"  unfold {cf.NS}card at *",
              "  exact max_le (le_of_lt (lt_of_not_ge fun h' ↦ h.not_ge (max_le le_rfl h'))) le_rfl",
              "example {κ : Cardinal.{u}} : ℵ₁ ≤ κ ↔ ℵ₀ < κ := Cardinal.aleph_one_le_iff",
              "example {κ : Cardinal.{u}} {n : ℕ} : κ < n + 1 ↔ κ ≤ n := Cardinal.lt_natCast_add_one_iff",
              "example : (ℵ₁ : Cardinal.{u}) ≤ 𝔠 := Cardinal.aleph_one_le_continuum",
              "example (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : (𝔠 : Cardinal.{u}) ≤ ℵ₁ :=",
              "  (TopologyByExample.Cardinals.continuum_eq_aleph_one_of_ch ch).le",
              "example (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) : (ℵ₁ : Cardinal.{u}) < 𝔠 :=",
              "  TopologyByExample.Cardinals.aleph_one_lt_continuum_of_not_ch h",
              "example : (𝔠 : Cardinal.{u}) < 2 ^ 𝔠 := Cardinal.cantor _", "end", ""]
    lines += ["example {κ : Cardinal.{u}} (hl : ℵ₁ ≤ κ) (hu : κ ≤ 𝔠) (ch : (𝔠 : Cardinal.{u}) = ℵ₁) : κ = ℵ₁ :=",
              "  le_antisymm (hu.trans ch.le) hl", ""]
    for sid, items in cf.read_computations(c).items():
        space = _wrap(c.spaces[sid].lean["type"])
        lines += [f"-- {sid}"]
        for a, op, b, proof in items:
            lines += [f"example{_required_binders(c, sid)} : {term(a, space)} {op} {term(b, space)} :=",
                      f"  {proof}", f"assert_standard_axioms {proof}", ""]
    raw = cf.NS + "Unfloored."
    for sid, entry in cf.finite_profiles(c).items():
        space = _wrap(c.spaces[sid].lean["type"])
        params = " ".join(map(str, entry.parameters))
        lines += [f"-- {sid}, without the infinite floor", f"assert_standard_axioms {entry.theorem}",
                  f"example : {raw}Profile {space} {params} := {entry.theorem}"]
        for key in cf.FUNCTIONS:
            n = entry.values[key]
            if n is None:
                continue
            expr = term("size", space) if key == "size" else f"{raw}{key} {space}"
            arg = " (by infer_instance)" if key == "pseudocharacter" else ""
            lines += [f"example : {expr} = ({n} : Cardinal) := {entry.theorem}.{key}{arg}"]
        lines.append("")
    return lines
