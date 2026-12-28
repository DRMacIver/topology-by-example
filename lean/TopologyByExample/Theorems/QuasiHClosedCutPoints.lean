/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.CutPoints
import all TopologyByExample.Theorems.LeafBundle025
import Mathlib.Tactic.TypeStar

/-!
# Cut points in quasi-H-closed spaces

The far sides arising in the compactness obstruction in `LeafBundle025`
are closed sets with nonempty interiors. A directed family of such
sets has nonempty intersection already in a quasi-H-closed space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Quasi-H-closedness suffices for directed families with nonempty interiors. -/
theorem QuasiHClosedSpace.nonempty_sInter (h : QuasiHClosedSpace X)
    {c : Set (Set X)} (hn : c.Nonempty) (hd : DirectedOn (· ⊇ ·) c)
    (hc : ∀ s ∈ c, IsClosed s) (hi : ∀ s ∈ c, (interior s).Nonempty) :
    (⋂₀ c).Nonempty := by
  classical
  by_contra he
  let 𝒰 := {u : Set X | uᶜ ∈ c}
  have ho (u : Set X) (hu : u ∈ 𝒰) : IsOpen u := isClosed_compl_iff.mp (hc _ hu)
  have hcover : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hx
    exact he ⟨x, mem_sInter.mpr fun s hs ↦ by
      by_contra hxs
      exact hx (mem_sUnion.mpr ⟨sᶜ, show sᶜᶜ ∈ c by simpa, hxs⟩)⟩
  obtain ⟨s, hs, hf, hcl⟩ := h 𝒰 ho hcover
  have lower (F : Set (Set X)) (hF : F.Finite) (hs : F ⊆ 𝒰) :
      ∃ b ∈ c, ∀ u ∈ F, b ⊆ uᶜ := by
    induction F, hF using Set.Finite.induction_on with
    | empty =>
      obtain ⟨b, hb⟩ := hn
      exact ⟨b, hb, fun _ hu ↦ (notMem_empty _ hu).elim⟩
    | @insert u F _ _ ih =>
      obtain ⟨b, hb, hsub⟩ := ih (fun _ hv ↦ hs (mem_insert_of_mem _ hv))
      obtain ⟨d, hd', hdb, hdu⟩ := hd b hb uᶜ (hs (mem_insert _ _))
      refine ⟨d, hd', fun v hv ↦ ?_⟩
      rcases mem_insert_iff.mp hv with rfl | hv
      · exact hdu
      exact hdb.trans (hsub _ hv)
  obtain ⟨b, hb, hsub⟩ := lower s hf hs
  obtain ⟨x, hx⟩ := hi _ hb
  obtain ⟨U, hu, hxu⟩ := hcl x
  exact (show x ∉ closure U by
    rw [← mem_compl_iff, ← interior_compl]
    exact interior_mono (hsub _ hu) hx) hxu

namespace ForbiddenTriples

/-- Far sides of cuts give a chain of closed sets with empty intersection.
Each lies inside the interior of every strictly larger member. -/
theorem cutPointSpace_chain [CutPointSpace X] :
    ∃ c : Set (Set X), IsChain (· ⊆ ·) c ∧ c.Nonempty ∧
      (∀ F ∈ c, IsClosed F ∧ (interior F).Nonempty) ∧
      (∀ F ∈ c, ∀ G ∈ c, F ⊂ G → F ⊆ interior G) ∧ ⋂₀ c = ∅ := by
  classical
  by_contra h
  obtain ⟨p₀, hp₀⟩ := (CutPointSpace.hasClosedPoint (X := X)).exists_isClosed
  have hne : ({p₀}ᶜ : Set X).Nonempty := by
    by_contra h
    apply CutPointSpace.cut p₀
    rw [not_nonempty_iff_eq_empty.mp h]
    exact isPreconnected_empty
  obtain ⟨r, hr⟩ := hne
  let I := {p : X // p ≠ r ∧ IsClosed ({p} : Set X)}
  let a (p : I) : Split r p.val := Classical.choice (closed_split p.property.1 p.property.2)
  let B (p : I) := (a p).nearᶜ
  have mem (p : I) : p.val ∈ B p := (a p).near_omit
  have nested (q p : I) (h : q.val ∈ B p) : B q ⊆ B p := by
    by_cases he : q.val ∈ (a p).far
    · exact ((a p).nested (a q) he).1
    · rw [show q = p from Subtype.ext ((a p).only h he)]
  have lb : ∀ c ⊆ range B, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ F ∈ range B, ∀ G ∈ c, F ⊆ G := by
    intro c hsub hch hn
    have hc : ∀ F ∈ c, IsClosed F := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact (a p).near_open.isClosed_compl
    have hi : ∀ F ∈ c, (interior F).Nonempty := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact (a p).other.mono (interior_maximal
        (fun _ hx hy ↦ disjoint_left.mp (a p).disjoint hy hx) (a p).far_open)
    have hinter : (⋂₀ c).Nonempty := by
      by_contra he
      refine h ⟨c, hch, hn, fun F hf ↦ ⟨hc F hf, hi F hf⟩, ?_,
        not_nonempty_iff_eq_empty.mp he⟩
      intro F hf G hg hfg
      obtain ⟨q, rfl⟩ := hsub hf
      obtain ⟨p, rfl⟩ := hsub hg
      have hp : p.val ∉ B q := fun hs ↦ hfg.2 (nested _ _ hs)
      have hfar : B q ⊆ (a p).far := by
        intro x hx
        exact Classical.byContradiction fun hn ↦ hp ((a p).only (hfg.1 hx) hn ▸ hx)
      exact hfar.trans (interior_maximal
        (fun _ hx hy ↦ disjoint_left.mp (a p).disjoint hy hx) (a p).far_open)
    have hroot : r ∉ ⋂₀ c := by
      obtain ⟨F, hf⟩ := hn
      obtain ⟨p, rfl⟩ := hsub hf
      exact fun h ↦ mem_sInter.mp h _ hf (a p).root
    obtain ⟨z, hz, hzc⟩ := closed_member (isClosed_sInter hc) hinter
      (fun e ↦ hroot (by rw [e]; trivial))
    have hzr : z ≠ r := fun e ↦ hroot (e ▸ hz)
    refine ⟨_, mem_range_self (f := B) ⟨z, hzr, hzc⟩, ?_⟩
    intro F hF
    obtain ⟨p, rfl⟩ := hsub hF
    exact nested _ _ (mem_sInter.mp hz _ hF)
  obtain ⟨M, -, ⟨p, rfl⟩, hmin⟩ :=
    zorn_superset_nonempty (range B) lb _ (mem_range_self ⟨p₀, Ne.symm hr, hp₀⟩)
  obtain ⟨y, hy, hyc⟩ := (a p).far_closed_member
  have hyr : y ≠ r := fun he ↦ disjoint_left.mp (a p).disjoint (he.symm ▸ (a p).root) hy
  obtain ⟨hs, hout⟩ := (a p).nested (a ⟨y, hyr, hyc⟩) hy
  exact hout (hmin (mem_range_self ⟨y, hyr, hyc⟩) hs (mem p))

/-- No cut-point space has the finite dense union property. -/
theorem not_quasiHClosed_of_cutPointSpace [CutPointSpace X] : ¬QuasiHClosedSpace X := by
  intro h
  obtain ⟨c, hc, hn, hf, -, he⟩ := cutPointSpace_chain (X := X)
  have hd : DirectedOn (· ⊇ ·) c := fun U hu V hv ↦ by
    rcases hc.total hu hv with h | h
    · exact ⟨U, hu, Subset.rfl, h⟩
    · exact ⟨V, hv, h, Subset.rfl⟩
  exact (h.nonempty_sInter hn hd (fun F hF ↦ (hf F hF).1)
    (fun F hF ↦ (hf F hF).2)).ne_empty he

end ForbiddenTriples

end TopologyByExample
