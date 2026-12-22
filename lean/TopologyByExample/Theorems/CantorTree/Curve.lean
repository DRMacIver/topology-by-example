/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.BranchData
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Topology.TietzeExtension

/-!
# Closing two branches into a separating curve

Restrict to a Cantor window where the two graphs have disjoint height ranges.
Tietze extensions close them by vertical caps away from the Cantor coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.MetricZFC

open MillerPlane MillerGraphs Conj5Carrier

variable {D : Core} {T : Tree D} {V : Set cantorSet} {L F : Set carrier}

private def Branch.graph (a : Branch T V L F) (p : carrier) : Prop :=
  ∃ x : cantorSet, p.val = (x.val, a.f x)

private theorem Branch.extendWindow (a : Branch T V L F) {l r u v : ℝ}
    (hl : l ∉ cantorSet) (hr : r ∉ cantorSet) (huv : u < v)
    (hV : ∀ x : cantorSet, x.val ∈ Icc l r → x ∈ V)
    (h : ∀ x : cantorSet, x.val ∈ Icc l r → a.f x ∈ Ioo u v) :
    ∃ f : C(ℝ, ℝ), (∀ y, f y ∈ Ioo u v) ∧
      (∀ x : cantorSet, x.val ∈ Icc l r → f x = a.f x) ∧
      Dense {x : cantorWindow l r | (x.val, f x) ∈ pins D} := by
  let j : cantorWindow l r → cantorSet := fun x ↦ ⟨x, x.property.1⟩
  let g : C(cantorWindow l r, ℝ) :=
    a.f.comp ⟨j, (isOpenEmbedding_cantorWindow hl hr).continuous⟩
  obtain ⟨f, hf, hfg⟩ := g.exists_restrict_eq_forall_mem_of_closed
    (fun x ↦ h (j x) x.property.2) (nonempty_Ioo.mpr huv) (isCompact_cantorWindow l r).isClosed
  have he (x : cantorSet) (hx : x.val ∈ Icc l r) : f x = a.f x :=
    congrArg (fun k : C(cantorWindow l r, ℝ) ↦ k ⟨x, x.property, hx⟩) hfg
  refine ⟨f, hf, he, ?_⟩
  intro x
  have hsub := a.dense (hV (j x) x.property.2)
  have hopen : IsOpenMap j := (isOpenEmbedding_cantorWindow hl hr).isOpenMap
  apply closure_mono _ (hopen.preimage_closure_subset_closure_preimage hsub)
  intro y hy
  change (y.val, f y.val) ∈ pins D
  have hh : f y.val = a.f (j y) := he (j y) y.property.2
  rw [hh]
  exact hy

private theorem pairCurve (a b : Branch T V L F) (hV : IsOpen V) (hVn : V.Nonempty)
    (hab : ∀ x ∈ V, a.f x < b.f x) :
    ∃ J : LocalCurve (pins D), (∀ p : carrier, p.val ∈ J.curve ↔
      p.val.1 ∈ Ioo J.left J.right ∧ (a.graph p ∨ b.graph p)) ∧
      ∀ x : cantorSet, x.val ∈ Ioo J.left J.right → x ∈ V := by
  obtain ⟨x, hx⟩ := hVn
  obtain ⟨q, haq, hqb⟩ := exists_between (hab x hx)
  have hA (z : cantorSet) : a.f z ∈ Ioo (-1 : ℝ) 1 := T.height _ T.start _ (a.root z)
  have hB (z : cantorSet) : b.f z ∈ Ioo (-1 : ℝ) 1 := T.height _ T.start _ (b.root z)
  let W := V ∩ (a.f ⁻¹' Iio q ∩ b.f ⁻¹' Ioi q)
  have hW : IsOpen W := hV.inter ((isOpen_Iio.preimage a.f.continuous).inter
    (isOpen_Ioi.preimage b.f.continuous))
  obtain ⟨U, hU, hUW⟩ := isOpen_induced_iff.mp hW
  have hxU : x.val ∈ U := show x ∈ (Subtype.val ⁻¹' U : Set cantorSet) from
    hUW.symm ▸ (show x ∈ W from ⟨hx, haq, hqb⟩)
  obtain ⟨s, t, ⟨hs, ht⟩, hst⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hU.mem_nhds hxU)
  obtain ⟨l, r, hsl, _, _, hrt, hl, hr, _, _, hxC⟩ :=
    exists_cantorWindow x.property hs ht countable_empty
  have hw (y : cantorSet) (hy : y.val ∈ Icc l r) : y ∈ W := by
    rw [← hUW]
    exact hst ⟨hsl.trans_le hy.1, hy.2.trans_lt hrt⟩
  have hv (y : cantorSet) (hy : y.val ∈ Icc l r) : y ∈ V := (hw y hy).1
  obtain ⟨f, hf, hfa, hfd⟩ := a.extendWindow hl hr ((hA x).1.trans haq) hv
    (fun y hy ↦ ⟨(hA y).1, (hw y hy).2.1⟩)
  obtain ⟨g, hg, hgb, hgd⟩ := b.extendWindow hl hr (hqb.trans (hB x).2) hv
    (fun y hy ↦ ⟨(hw y hy).2.2, (hB y).2⟩)
  let hfg (y : ℝ) := (hf y).2.trans (hg y).1
  have hht (p : ℝ × ℝ) (hp : p ∈ graphCurve f g hfg l r) : p.2 ∈ Ioo (-1 : ℝ) 1 :=
    ⟨(hf p.1).1.trans_le (graphCurve_bounds f g hfg hp).2.1,
      (graphCurve_bounds f g hfg hp).2.2.trans_lt (hg p.1).2⟩
  refine ⟨⟨l, r, f, g, hfg, hl, hr, ⟨x, hxC⟩, hht, hfd, hgd⟩, ?_,
    fun y hy ↦ hv y ⟨hy.1.le, hy.2.le⟩⟩
  intro p
  change p.val ∈ graphCurve f g hfg l r ↔ p.val.1 ∈ Ioo l r ∧ _
  constructor
  · intro hp
    have hc := fst_mem_cantorSet p.property ⟨(hht _ hp).1.le, (hht _ hp).2.le⟩
    let y : cantorSet := ⟨p.val.1, hc⟩
    have hi := (graphCurve_bounds f g hfg hp).1
    have ho := cantorWindow_subset_Ioo hl hr (show p.val.1 ∈ cantorWindow l r from ⟨hc, hi⟩)
    refine ⟨ho, ?_⟩
    rcases ((mem_graphCurve_iff_of_ne_caps f g hfg ho.1.ne' ho.2.ne).mp hp).2 with h | h
    · exact Or.inl ⟨y, Prod.ext rfl (h.trans (hfa y hi))⟩
    · exact Or.inr ⟨y, Prod.ext rfl (h.trans (hgb y hi))⟩
  · rintro ⟨ho, h⟩
    have hi : p.val.1 ∈ Icc l r := ⟨ho.1.le, ho.2.le⟩
    apply (mem_graphCurve_iff_of_ne_caps f g hfg (y := p.val.2) ho.1.ne' ho.2.ne).mpr
    refine ⟨hi, ?_⟩
    rcases h with ⟨y, he⟩ | ⟨y, he⟩
    · rw [he] at hi ⊢
      exact Or.inl (hfa y hi).symm
    · rw [he] at hi ⊢
      exact Or.inr (hgb y hi).symm

private def tests (e : ℕ → T.nodes) : ℕ → Set carrier
  | 0 => {p | p.val.1 ∈ cantorSet}
  | n + 1 => Subtype.val ⁻¹' (e n).val

private theorem Branch.pattern (a : Branch T V L F) (e : ℕ → T.nodes)
    (he : Function.Surjective e) :
    ∃ A : Set ℕ, ∀ p : carrier, p ∉ D.points →
      (a.graph p ↔ {n | p ∈ tests e n} = A) := by
  obtain ⟨c, hc⟩ := a.code
  let A : Set ℕ := {n | Nat.casesOn n True (fun m ↦ (e m).val ∈ c)}
  refine ⟨A, ?_⟩
  intro p hp
  have hoff : p.val ∉ pins D := by
    rintro ⟨u, hu, heq⟩
    exact hp (Subtype.val_injective heq ▸ hu)
  constructor
  · rintro ⟨x, hx⟩
    rw [hx] at hoff
    have h := (hc x (a.f x) hoff).mp rfl
    ext n
    cases n with
    | zero =>
      change p.val.1 ∈ cantorSet ↔ True
      rw [hx]
      exact iff_true_intro x.property
    | succ n =>
      change p.val ∈ (e n).val ↔ (e n).val ∈ c
      rw [hx]
      exact h _ (e n).property
  · intro h
    have hx : p.val.1 ∈ cantorSet :=
      show (0 : ℕ) ∈ {n | p ∈ tests e n} from h.symm ▸ (show 0 ∈ A from trivial)
    let x : cantorSet := ⟨p.val.1, hx⟩
    refine ⟨x, Prod.ext rfl ((hc x p.val.2 hoff).mpr ?_)⟩
    intro B hB
    obtain ⟨n, hn⟩ := he ⟨B, hB⟩
    have hi : p.val ∈ (e n).val ↔ (e n).val ∈ c := Set.ext_iff.mp h (n + 1)
    rw [hn] at hi
    exact hi

/-- Closing pairs of selected branches yields the separating-curve scheme. -/
theorem scheme_of_branches (T : Tree D) (h : HasBranches T) : Nonempty Scheme := by
  have : Countable T.nodes := T.countable
  have : Nonempty T.nodes := ⟨⟨T.root, T.start⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat T.nodes
  let good (J : LocalCurve (pins D)) :=
    ∃ (V : Set cantorSet) (L F : Set carrier) (a b : Branch T V L F),
      ∀ p : carrier, p.val ∈ J.curve ↔ p.val.1 ∈ Ioo J.left J.right ∧
        (a.graph p ∨ b.graph p)
  refine ⟨⟨D, Subtype.val ⁻¹' T.root, T.compact_root.isClosed.preimage continuous_subtypeVal,
    T.thin_root.isMeagre, tests e, ?_, good, ?_, ?_, ?_⟩⟩
  · rintro (_ | n)
    · exact isClosed_cantorSet.preimage (continuous_fst.comp continuous_subtypeVal)
    · exact (T.compact _ (e n).property).isClosed.preimage continuous_subtypeVal
  · rintro J ⟨V, L, F, a, b, hJ⟩
    obtain ⟨A, hA⟩ := a.pattern e he
    obtain ⟨B, hB⟩ := b.pattern e he
    exact ⟨A, B, fun p hp ↦ (hJ p).trans (and_congr_right fun _ ↦
      or_congr (hA p hp) (hB p hp))⟩
  · rintro J ⟨V, L, F, a, b, hJ⟩ p hp
    change p.val ∈ T.root
    rcases ((hJ p).mp hp).2 with ⟨x, hx⟩ | ⟨x, hx⟩
    · exact hx.symm ▸ a.root x
    · exact hx.symm ▸ b.root x
  · intro R F hF
    obtain ⟨V, L, hV, hVn, hL, a, b, hab⟩ := h R F hF
    obtain ⟨J, hJ, hv⟩ := pairCurve a b hV hVn hab
    refine ⟨J, ⟨V, L, F, a, b, hJ⟩, ?_, ?_⟩
    · intro p hp hd hj
      rcases ((hJ p).mp hj).2 with ⟨x, hx⟩ | ⟨x, hx⟩
      · exact a.avoids x p hp hd hx
      · exact b.avoids x p hp hd hx
    · have hc (p) (hp : p ∈ D.points) (hj : p.val ∈ J.curve) : p ∈ L := by
        obtain ⟨hw, hgraph⟩ := (hJ p).mp hj
        rcases hgraph with ⟨x, hx⟩ | ⟨x, hx⟩
        · rw [hx] at hw
          exact a.color x (hv x hw) p hp hx
        · rw [hx] at hw
          exact b.color x (hv x hw) p hp hx
      rcases hL with rfl | rfl
      · exact Or.inl hc
      · exact Or.inr hc

end TopologyByExample.MetricZFC
