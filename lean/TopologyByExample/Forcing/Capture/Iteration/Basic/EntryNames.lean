/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.MixEntries
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Row

/-!
# Comparison and mixing for arbitrary tables of names

For a table of names we compare the values by inclusion. To mix
entries over a fixed guide, first mix their names. Only the final step
of assigning a tag requires a hypothesis concerning the actual iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {wide : Bool} {X n ξ η p a b e : ZFSet.{u}}

/-- A ground table assigning a name to every pair of a guide and a tag. -/
structure EntryNames (P : ForcingPoset M.carrier) (X : ZFSet.{u}) (wide : Bool) : Prop where
  mem : X ∈ M.carrier
  name : ∀ ⦃e⦄, e ∈ entries M.carrier wide → Name P (apply X e)

namespace EntryNames

variable (L : EntryNames P X wide)

/-- Interpret an entry as a bundled forcing name. -/
def entry (he : e ∈ entries M.carrier wide) : P.Name :=
  ⟨_, (L.name he).mem, (L.name he).isName⟩

include L

theorem row_iff (hp : p ∈ P.P) (ha : a ∈ entries M.carrier wide) (hb : b ∈ entries M.carrier wide) :
    ZFSet.pair p (ZFSet.pair a b) ∈ row M.carrier P.P P.le X wide ↔
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X a) ⊆ val G (apply X b) :=
  (pair_mem_row hp ha hb).trans (sub_iff (L.name ha) (L.name hb) hp)

theorem row_truth (hG : IsGeneric P G) (ha : a ∈ entries M.carrier wide)
    (hb : b ∈ entries M.carrier wide) :
    val G (apply X a) ⊆ val G (apply X b) ↔
      ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ row M.carrier P.P P.le X wide :=
  (sub_truth (L.name ha) (L.name hb) hG).trans (exists_congr fun _ ↦ and_congr_right fun hp ↦
    (pair_mem_row (hG.subset hp) ha hb).symm)

/-- Mix entries over a fixed guide, retaining the tag of that guide.
For a family of indistinguishable names it suffices to represent one. -/
theorem mix (hn : n ∈ letters M.carrier wide)
    (encode : ∀ τ : P.Name, (∀ G, ∀ hg : IsGeneric P G, ∃ i ∈ aleph1In M.carrier,
      τ.eval hg = val G (apply X (ZFSet.pair n i))) →
      ∃ i ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
        val G (apply X (ZFSet.pair n i)) = τ.eval hg)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hnum : ∀ p ∈ P.P, ∀ e ∈ entries M.carrier wide, R p e →
      ∃ i ∈ aleph1In M.carrier, e = ZFSet.pair n i)
    (huniq : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Compat p q → ∀ e ∈ entries M.carrier wide,
      ∀ e' ∈ entries M.carrier wide, R p e → R q e' → e = e') :
    ∃ i ∈ aleph1In M.carrier, ∀ p ∈ P.P, ∀ e ∈ entries M.carrier wide, R p e →
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X (ZFSet.pair n i)) = val G (apply X e) := by
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  let δ := L.entry (mem_entries.mpr ⟨hn, h0⟩)
  obtain ⟨τ, hτ⟩ := δ.mix_entries (entries_mem wide) L.mem
    (fun _ he ↦ (L.name he).isName) hR huniq
  obtain ⟨i, hi, he⟩ := encode τ fun G hg ↦ by
    rcases (hτ G hg).2 with h | ⟨p, hp, e, h, hr⟩
    · exact ⟨_, h0, h⟩
    obtain ⟨j, hj, rfl⟩ := hnum p (hg.subset hp) e h hr
    exact ⟨j, hj, (hτ G hg).1 p hp _ h hr⟩
  exact ⟨i, hi, fun p _ e h hr G hg hp ↦ (he G hg).trans ((hτ G hg).1 p hp e h hr)⟩

end EntryNames

end TopologyByExample.Forcing.CaptureIteration
