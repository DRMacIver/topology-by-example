import Halbeisen
/-!
# Axiom audit (ported from the Engelking formalization's scripts/AxiomAudit.lean)

For every declaration defined in a module whose name starts with `Halbeisen` (whatever its
namespace), collect the axioms it depends on (transitively, across files) and classify it:

* `proved`: only Lean's standard axioms `propext`, `Classical.choice`, `Quot.sound`
* `sorry`: depends on `sorryAx` (a `sorry` here or in anything it uses)
* `BAD`: depends on any other axiom (`axiom` declarations, `native_decide` via
  `Lean.ofReduceBool`, ...), or is itself an `axiom`

Theorems, definitions, instances, inductives: every non-internal constant is classified. Prints one
line per constant, `<status> <kind> <module> <name>`, followed by
`TOTAL decls=<n> proved=<n> sorry=<n> bad=<n>`.
Run from work/halbeisen/build with `lake env lean ../scripts/AxiomAudit.lean` after `lake build`
(check_all.sh does this).
-/
open Lean Elab Command

run_cmd do
  let env ← getEnv
  let std : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let mut lines : Array String := #[]
  let mut nProved := 0
  let mut nSorry := 0
  let mut nBad := 0
  for (n, ci) in env.constants.toList do
    if n.isInternalDetail then continue
    let some idx := env.getModuleIdxFor? n | continue
    let mod := env.header.moduleNames[idx.toNat]!
    unless (`Halbeisen).isPrefixOf mod do continue
    let kind := match ci with
      | .thmInfo _ => "theorem" | .defnInfo _ => "def" | .axiomInfo _ => "axiom"
      | .opaqueInfo _ => "opaque" | .inductInfo _ => "inductive" | .ctorInfo _ => "ctor"
      | .recInfo _ => "rec" | .quotInfo _ => "quot"
    let axs ← liftCoreM (collectAxioms n)
    let other := axs.filter (fun a => !std.contains a && a != ``sorryAx)
    let status :=
      if kind == "axiom" then "BAD[is-axiom]"
      else if !other.isEmpty then s!"BAD{other.toList}"
      else if axs.contains ``sorryAx then "sorry" else "proved"
    if status == "proved" then nProved := nProved + 1
    else if status == "sorry" then nSorry := nSorry + 1
    else nBad := nBad + 1
    lines := lines.push s!"{status} {kind} {mod} {n}"
  for l in lines.qsort (· < ·) do IO.println l
  IO.println s!"TOTAL decls={lines.size} proved={nProved} sorry={nSorry} bad={nBad}"
