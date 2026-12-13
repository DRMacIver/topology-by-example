/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Spaces.MooreLSpace.Oscillation

/-!
# Two traces above a closed ordinal

Apply Lucas Wiman's Moore oscillation chain to one row. The agreement along
the chain lets us use the last row simultaneously at the two endpoint columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The endpoints of a chain of length `p` realize the desired difference on the
initial traces, with strict inequality at the last element of each trace. -/
theorem pair_prototype (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (X : Set Ω) (hX : ∀ γ, ∃ α ∈ X, γ < α) (p : ℕ)
    (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) :
    ∃ δ : Ω, Order.IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∃ a ∈ X, δ ≤ a ∧ ∃ b ∈ X, δ ≤ b ∧ ∃ c ∈ X, δ ≤ c ∧
        (∀ y ∈ ({b,c} : Set Ω), ∃ x ∈ L δ y, (∀ z ∈ L δ y, z ≤ x) ∧ e y x < e a x) ∧
        oscList (e a) (e c) ((L δ c).sort (· ≤ ·)) =
          oscList (e a) (e b) ((L δ b).sort (· ≤ ·)) + p := by
  let R : Set (Fin 1 → Ω) := {r | r 0 ∈ X}
  obtain ⟨G,hG,hg⟩ := exists_stepEq e L R X he hL
  obtain ⟨H,hH,hh⟩ := exists_stepGt e L R X he hL
  obtain ⟨δ,_,hδ,hclosed,hclub⟩ := exists_closedUnder (F ⊔ (G ⊔ H))
    (fun ν ↦ (hF ν).union ((hG ν).union (hH ν))) ⊥
  obtain ⟨hf,hgh⟩ := closedUnder_union.mp hclosed
  obtain ⟨hgδ,hhδ⟩ := closedUnder_union.mp hgh
  have hs : StepGt e L R X δ := by
    apply hh δ hδ hhδ
    intro β hβ
    obtain ⟨γ,hβγ,hγδ,hl,hc⟩ := hclub β hβ
    exact ⟨γ,hβγ,hγδ,hl,(closedUnder_union.mp (closedUnder_union.mp hc).2).2⟩
  obtain ⟨x,hx,hδx⟩ := hX δ
  obtain ⟨u,v,hm,_,ha,ht,ho⟩ := exists_chain e L R X (hg δ hδ hgδ) hs
    (fun _ ↦ x) hx (fun _ ↦ hδx.le) x hx hδx.le p
  let a := u (Fin.last p) 0
  have agree (i : Fin (p+1)) (z : Ω) (hz : z ∈ L δ (v i)) :
      e a z = e (u i 0) z := ((ha i _ (Fin.le_last i)).1 0).of_mem hz
  have last (i : Fin (p+1)) :
      ∃ y ∈ L δ (v i), (∀ z ∈ L δ (v i), z ≤ y) ∧ e (v i) y < e a y := by
    obtain ⟨y,hy,hymax,hylt⟩ := ht i 0
    exact ⟨y,hy,hymax,by rwa [agree i y hy]⟩
  have h0 := hm 0
  have hp := hm (Fin.last p)
  refine ⟨δ,hδ,hf,a,hp.1,hp.2.1 0,v 0,h0.2.2.1,h0.2.2.2,v (Fin.last p),
    hp.2.2.1,hp.2.2.2,?_,?_⟩
  · intro y hy
    rcases mem_insert_iff.mp hy with rfl | hy
    · exact last 0
    rw [mem_singleton_iff.mp hy]
    exact last _
  have heq : oscList (e a) (e (v 0)) ((L δ (v 0)).sort (· ≤ ·)) =
      oscList (e (u 0 0)) (e (v 0)) ((L δ (v 0)).sort (· ≤ ·)) :=
    oscList_congr (fun z hz ↦ agree 0 z (by simpa using hz)) (fun _ _ ↦ rfl)
  rw [heq]
  exact ho (Fin.last p) 0

end TopologyByExample.PengWu
