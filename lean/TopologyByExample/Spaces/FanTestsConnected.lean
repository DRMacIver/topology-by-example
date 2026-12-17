/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanTests
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.TinyBundle033

/-!
# Connected subtrees in the tree of fan tests

A clopen test is constant between each foot and its attaching point.
The resulting binary label on the cube vertices is sequentially continuous
along the defective points, so it extends to the whole cube.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.FanTests


namespace Tree

section
variable {J : Type} [System J]

/-- The tree is sequential as its topology is tested on metric spaces and sequences. -/
instance : SequentialSpace (TreeOf J) where
  isClosed_of_seq F h := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    constructor
    · intro w t n
      rw [preimage_compl]
      exact (IsSeqClosed.isClosed (h.preimage (continuous_arm w t n).seqContinuous)).isOpen_compl
    intro w t hw
    by_contra hn
    obtain ⟨φ, hm, hφ⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, feet w t n ∈ F from hn)
    exact hw (h hφ ((tendsto_feet w t).comp hm.tendsto_atTop))

/-- Distinct roots. -/
theorem injective_apex : Function.Injective (apex (J := J)) :=
  fun _ _ he ↦ by cases he; rfl

end

/-- A subtree containing the children of all its vertices and almost all apexes
is connected, using the extension theorem for binary functions. -/
theorem descendants
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f)
    {S : Set Tree} (hs : ∀ w ∈ S, ∀ z, child w z ∈ S)
    (hi : ∀ w ∈ S, ∀ t n z, inner w t n z ∈ S)
    (ha : {i | apex i ∈ S} ∈ ultra) : IsPreconnected S := by
  rw [isPreconnected_iff_preconnectedSpace]
  have visit {V : Set S} (hv : IsClopen V) (w : S) (hw : w ∈ V) :
      {i | ∃ hi : apex i ∈ S, (⟨apex i, hi⟩ : S) ∈ V} ∈ ultra := by
    let T := {x | SequentialBridgeTree.Used x ∧ point w.val x ∈ S}
    have hT : {x | Bad x} ⊆ T := by
      intro x hx
      exact ⟨Or.inr (Or.inr hx), (point_bad _ hx).symm ▸ hs _ w.property _⟩
    let r (x : T) : S := ⟨point w.val x.val, x.property.2⟩
    let f := V.boolIndicator ∘ r
    have hf (u : ℕ → T) (x : T) (hu : ∀ n, Bad (u n).val)
        (ht : Tendsto u atTop (𝓝 x)) : Tendsto (f ∘ u) atTop (𝓝 (f x)) := by
      let t : Test := ⟨x.val, x.property.1, fun n ↦ ⟨(u n).val, hu n⟩,
        tendsto_subtype_rng.mp ht, ∅⟩
      have ha' (n : ℕ) (z : Z) : arm w.val t n z ∈ S := by
        by_cases hz : z = q
        · rw [hz, arm_q]
          exact hs _ w.property _
        rw [show arm w.val t n z = inner w.val t n ⟨z, hz⟩ from arm_inner _ _ _ ⟨z, hz⟩]
        exact hi _ w.property _ _ _
      let a (n : ℕ) (z : Z) : S := ⟨arm w.val t n z, ha' n z⟩
      have hc (n : ℕ) : Continuous (a n) := (continuous_arm _ _ _).subtype_mk _
      have hr : Tendsto (fun n ↦ a n p) atTop (𝓝 (r x)) :=
        tendsto_subtype_rng.mpr (tendsto_feet w.val t)
      have hl := ((continuous_boolIndicator_iff_isClopen _).mpr hv).seqContinuous hr
      convert hl using 1 <;> try rfl
      funext n
      have he : r (u n) = a n q := Subtype.ext (by
        change point _ _ = arm _ _ _ _
        rw [point_bad _ (hu n), arm_q])
      change V.boolIndicator (r (u n)) = V.boolIndicator (a n p)
      rw [he]
      have hm : a n q ∈ V ↔ a n p ∈ V :=
        ⟨fun h ↦ KnasterKuratowski.mem_of_isClopen (hv.preimage (hc n)) (a := q) (b := p) rfl h,
         fun h ↦ KnasterKuratowski.mem_of_isClopen (hv.preimage (hc n)) (a := p) (b := q) rfl h⟩
      exact Bool.eq_iff_iff.mpr (by simpa only [← V.mem_iff_boolIndicator] using hm)
    obtain ⟨g, hg, he⟩ := exists_continuous_extension_of_bad hfull hT hf
    have hc : centre ∈ T := ⟨Or.inl rfl, by rw [point_centre]; exact w.property⟩
    have hgc : g centre = true := by
      rw [he ⟨centre, hc⟩]
      exact (V.mem_iff_boolIndicator _).mp (show r ⟨centre, hc⟩ ∈ V by
        rwa [show r ⟨centre, hc⟩ = w from Subtype.ext (point_centre _)])
    have hh : {i | g (mark i) = true} ∈ ultra :=
      ((hg.tendsto _).comp tendsto_mark) (isOpen_discrete ({true} : Set Bool) |>.mem_nhds hgc)
    refine mem_of_superset (ultra.inter_mem ha hh) ?_
    rintro i ⟨hi, hgi⟩
    have hi' : mark i ∈ T := ⟨Or.inr (Or.inl ⟨i, rfl⟩), by rw [point_mark]; exact hi⟩
    refine ⟨hi, (V.mem_iff_boolIndicator _).mpr ?_⟩
    have hr : r ⟨mark i, hi'⟩ = ⟨apex i, hi⟩ := Subtype.ext (point_mark _ _)
    rw [← hr]
    exact (he ⟨mark i, hi'⟩).symm.trans hgi
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := ultra.nonempty_of_mem
    (ultra.inter_mem (visit hv x hx) (visit hv.compl y hy))
  exact hi' hi

section
variable {J : Type} [System J]

/-- The root of a branch. -/
def root : (TreeOf J) → J
  | apex i => i
  | child w _ => root w
  | inner w _ _ _ => root w

end

/-- Deleting countably many roots and their descendants leaves a nondegenerate
connected subspace. -/
theorem not_hasCountableDispersionSet_of_cube
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f) :
    ¬HasCountableDispersionSet Tree := by
  rintro ⟨D, hc, hd⟩
  let J := (root '' D)ᶜ
  let S := root ⁻¹' J
  have hJ : J ∈ ultra := mem_ultra_of_countable_compl (by simpa [J] using hc.image root)
  have hs : IsPreconnected S := descendants hfull (fun _ h _ ↦ h) (fun _ h _ _ _ ↦ h) hJ
  have hsub : S ⊆ Dᶜ := fun _ hx h ↦ hx (mem_image_of_mem _ h)
  exact notMem_ultra_of_countable (Set.Subsingleton.countable
    (show J.Subsingleton from fun _ hi _ hj ↦ injective_apex (hd S hsub hs hi hj))) hJ


/-- Every point shares a connected subtree with almost all roots. -/
instance : PreconnectedSpace Tree :=
  ⟨descendants continuous_of_seqContinuous_cube (fun _ _ _ ↦ trivial)
    (fun _ _ _ _ _ ↦ trivial) univ_mem⟩

/-- Deleting countably many points cannot leave a totally disconnected space. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Tree :=
  not_hasCountableDispersionSet_of_cube continuous_of_seqContinuous_cube

private def test (i : I) : Test :=
  ⟨centre, Or.inl rfl, fun n ↦ ⟨shift (i.1, n) centre, shift_bad _ _⟩,
    tendsto_shift (i := fun n ↦ (i.1, n)) (fun _ _ h ↦ congrArg Prod.snd h) _, ∅⟩

private theorem foot_limit (w : Tree) (i : I) :
    Tendsto (feet w (test i)) atTop (𝓝 w) := by
  simpa only [show (test i).x = centre from rfl, point_centre] using
    tendsto_feet w (test i)

section
variable {J : Type} [System J]

theorem closed_short (g : (TreeOf J) → ℕ) :
    IsClosed {x | ∃ w t n, n ≤ g w ∧ x = feet w t n} := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  constructor
  · intro w t n
    by_cases h : n ≤ g w
    · convert (isClosed_singleton (X := Z) (x := p)).isOpen_compl using 1
      ext z
      by_cases hz : z = q
      · simp [hz, feet_eq, Ne.symm p_ne_q]
      simp [arm, hz, feet_eq, h]
    · convert (isOpen_univ (X := Z)) using 1
      ext z
      by_cases hz : z = q
      · simp [hz, feet_eq]
      simp [arm, hz, feet_eq, h]
  intro w t _
  filter_upwards [eventually_gt_atTop (g w)] with n hn
  simp [feet_eq, hn.not_ge]


end
/-- Two levels of converging feet give a point of closure which is not a sequence limit. -/
theorem not_frechet (h₂ : T2Space Tree) : ¬FrechetUrysohnSpace Tree := by
  intro hf
  obtain ⟨i, -⟩ := ultra.nonempty_of_mem univ_mem
  let t := test i
  let a := feet (apex i) t
  let A := {x | ∃ n m, x = feet (a n) t m}
  have ha : apex i ∈ closure A := by
    apply isClosed_closure.mem_of_tendsto (foot_limit (apex i) i)
    exact Eventually.of_forall fun n ↦ mem_closure_of_tendsto (foot_limit (a n) i)
      (Eventually.of_forall fun m ↦ ⟨n, m, rfl⟩)
  obtain ⟨y, hy, ht⟩ := mem_closure_iff_seq_limit.mp ha
  choose N M hnm using hy
  have h (w : Tree) : ∃ b : ℕ, ∀ k ≥ b, a (N k) ≠ w := by
    by_cases hw : w = apex i
    · exact ⟨0, fun k _ ↦ by simp [a, feet_eq, hw]⟩
    have hc := (foot_limit w i).isCompact_insert_range.isClosed
    have hn : apex i ∉ insert w (range (feet w t)) := by simp [Ne.symm hw, feet_eq]
    obtain ⟨b, hb⟩ := eventually_atTop.1
      (ht.eventually (hc.isOpen_compl.eventually_mem hn))
    refine ⟨b, fun k hk he ↦ hb k hk (Or.inr ⟨M k, ?_⟩)⟩
    rw [hnm, he]
  choose b hb using h
  let g (w : Tree) := ∑ k ∈ Finset.range (b w), M k
  have hn := (closed_short g).mem_of_tendsto ht (Eventually.of_forall fun k ↦ by
    refine ⟨a (N k), t, M k, ?_, hnm k⟩
    exact Finset.single_le_sum (f := M) (fun _ _ ↦ Nat.zero_le _)
      (Finset.mem_range.mpr (lt_of_not_ge fun e ↦ hb _ k e rfl)))
  simp [feet_eq] at hn
end Tree
end TopologyByExample.FanTests
