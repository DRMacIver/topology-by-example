/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Prelude
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.SparseTwin042

/-!
# `TopologyByExample.Theorems.CountableLocalOrder`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ShrinkingPatch
section _Consolidated_001

/-!
# Patching homeomorphisms on shrinking sets

At a moved point the patch agrees locally with one map. At a common fixed
point continuity reduces to finitely many maps and a tail estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function

variable {X : Type*} [TopologicalSpace X] {U : ℕ → Set X} {f : ℕ → X ≃ₜ X}

private noncomputable def patchMap (U : ℕ → Set X) (f : ℕ → X ≃ₜ X) (x : X) : X :=
  open Classical in
  if h : ∃ n, x ∈ U n then f h.choose x else x

private theorem patchMap_apply (hd : Pairwise (Disjoint on U)) (f : ℕ → X ≃ₜ X)
    {n : ℕ} {x : X} (hx : x ∈ U n) : patchMap U f x = f n x := by
  have h : ∃ n, x ∈ U n := ⟨n,hx⟩
  have e : h.choose = n := by
    by_contra hn
    exact disjoint_left.mp (hd hn) h.choose_spec hx
  rw [patchMap, dite_eq_left h, e]

private theorem patchMap_fixed {x : X} (h : ∀ n, f n x = x) : patchMap U f x = x := by
  unfold patchMap
  split
  · exact h _
  · rfl

private theorem maps_patch_piece (hf : ∀ n x, x ∉ U n → f n x = x)
    (n : ℕ) : MapsTo (f n) (U n) (U n) := by
  intro x hx
  by_contra hn
  exact hn (((f n).injective (hf n _ hn)).symm ▸ hx)

private theorem leftInverse_patchMap (hd : Pairwise (Disjoint on U))
    (hf : ∀ n x, x ∉ U n → f n x = x) :
    LeftInverse (patchMap U fun n ↦ (f n).symm) (patchMap U f) := by
  intro x
  by_cases h : ∃ n, x ∈ U n
  · obtain ⟨n,hx⟩ := h
    rw [patchMap_apply hd f hx, patchMap_apply hd _ (maps_patch_piece hf n hx)]
    exact (f n).symm_apply_apply x
  simp [patchMap, h]

private theorem continuous_patchMap [T2Space X] (p : X)
    (hd : Pairwise (Disjoint on U)) (hp : ∀ n, p ∉ U n)
    (ht : ∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V)
    (hf : ∀ n x, x ∉ U n → f n x = x) : Continuous (patchMap U f) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases h : x ≠ p ∧ ∃ n, f n x ≠ x
  · obtain ⟨-, n, hn⟩ := h
    apply (f n).continuous.continuousAt.congr
    filter_upwards [(isOpen_ne_fun (f n).continuous continuous_id).mem_nhds hn] with y hy
    have hny : y ∈ U n := by
      by_contra hh
      exact hy (hf n y hh)
    exact (patchMap_apply hd f hny).symm
  have hx (n : ℕ) : f n x = x := by
    by_cases e : x = p
    · subst x
      exact hf n p (hp n)
    by_contra he
    exact h ⟨e,n,he⟩
  rw [ContinuousAt, patchMap_fixed hx]
  refine tendsto_def.mpr fun V hv ↦ ?_
  have htail : ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, y ∈ U n → f n y ∈ V := by
    by_cases e : x = p
    · subst x
      obtain ⟨N,hN⟩ := eventually_atTop.1 (ht V hv)
      exact ⟨N, Eventually.of_forall fun _ n hn hy ↦ hN n hn (maps_patch_piece hf n hy)⟩
    obtain ⟨A,B,ha,hb,hxa,hpb,hd'⟩ := t2_separation e
    obtain ⟨N,hN⟩ := eventually_atTop.1 (ht B (hb.mem_nhds hpb))
    refine ⟨N, ?_⟩
    filter_upwards [ha.mem_nhds hxa] with y hy n hn hny
    exact (disjoint_left.mp hd' hy (hN n hn hny)).elim
  obtain ⟨N,hN⟩ := htail
  have hhead : ∀ᶠ y in 𝓝 x, ∀ n ∈ Iio N, f n y ∈ V :=
    (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦
      ((f n).continuous.tendsto x).eventually (by rwa [hx n])
  filter_upwards [hv, hhead, hN] with y hy he hl
  change patchMap U f y ∈ V
  unfold patchMap
  split
  next h' =>
    rcases lt_or_ge h'.choose N with hn | hn
    · exact he _ hn
    · exact hl _ hn h'.choose_spec
  exact hy

/-- Homeomorphisms supported on pairwise disjoint sets shrinking to an exterior point
can be patched together, even when the sets are not open. -/
theorem exists_shrinking_patch [T2Space X] (p : X) (U : ℕ → Set X)
    (hd : Pairwise (Disjoint on U)) (hp : ∀ n, p ∉ U n)
    (ht : ∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) :
    ∃ g : X ≃ₜ X, ∀ n, EqOn g (f n) (U n) := by
  have hs : ∀ n x, x ∉ U n → (f n).symm x = x :=
    fun n x hx ↦ (f n).symm_apply_eq.mpr (hf n x hx).symm
  exact ⟨{
    toFun := patchMap U f
    invFun := patchMap U fun n ↦ (f n).symm
    left_inv := leftInverse_patchMap hd hf
    right_inv := leftInverse_patchMap hd (f := fun n ↦ (f n).symm) hs
    continuous_toFun := continuous_patchMap p hd hp ht hf
    continuous_invFun := continuous_patchMap p hd hp ht (f := fun n ↦ (f n).symm) hs
  }, fun _ _ hx ↦ patchMap_apply hd f hx⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.FirstLocalOrder
section _Consolidated_002

/-!
# Infinite order from strong local homogeneity

Around a nonisolated point we choose disjoint neighbourhoods converging to it.
On these neighbourhoods we can prescribe arbitrarily long times before a point
returns, and glue the resulting maps into one homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X] [FirstCountableTopology X]
  [StronglyLocallyHomogeneousSpace X]

private theorem shrinking_neighbourhoods (p : X) (hp : ¬ IsOpen ({p} : Set X)) :
    ∃ (U : ℕ → Set X) (q : ℕ → X), Pairwise (Disjoint on U) ∧ (∀ n, p ∉ U n) ∧
      (∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V) ∧ (∀ n, U n ∈ 𝓝 (q n)) ∧
      ∀ n, ¬ IsOpen ({q n} : Set X) := by
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  obtain ⟨B, hb⟩ := (𝓝 p).exists_antitone_basis
  have step (n : ℕ) : ∃ (m : ℕ) (V : Set X) (x : X), n < m ∧ V ⊆ B n ∧
      Disjoint V (B m) ∧ V ∈ 𝓝 x ∧ ¬ IsOpen ({x} : Set X) := by
    obtain ⟨D, hd, hdo, hpd⟩ :=
      mem_nhds_iff.mp (inter_mem (hb.mem n) (hw.mem_nhds hpw))
    obtain ⟨x, hx, hxp⟩ : ∃ x ∈ D, x ≠ p := by
      by_contra! h
      exact hp ((Subset.antisymm (show D ⊆ {p} from fun z hz ↦ h z hz)
        (singleton_subset_iff.mpr hpd)) ▸ hdo)
    obtain ⟨f, hf, -⟩ := hm p hpw x (hd hx).2
    obtain ⟨S, T, hs, ht, hxs, hpt, hst⟩ := t2_separation hxp
    obtain ⟨m, hmn, hmt⟩ :=
      ((eventually_gt_atTop n).and (hb.eventually_subset (ht.mem_nhds hpt))).exists
    refine ⟨m, S ∩ D, x, hmn, fun z hz ↦ (hd hz.2).1, hst.mono inter_subset_left hmt,
      (hs.inter hdo).mem_nhds ⟨hxs, hx⟩, fun ho ↦ hp ?_⟩
    rw [← hf] at ho
    simpa [Set.preimage_singleton] using (ho.preimage f.continuous)
  choose m V x hlt hsub hdis hmem hno using step
  let a : ℕ → ℕ := Nat.rec 0 fun _ i ↦ m i
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hlt (a n)
  have sep {i j : ℕ} (h : i < j) : Disjoint (V (a i)) (V (a j)) :=
    (hdis _).mono_right ((hsub _).trans (hb.antitone (ha.monotone (Nat.succ_le_of_lt h))))
  refine ⟨V ∘ a, x ∘ a, fun i j hij ↦ ?_, fun n hn ↦ ?_, fun D hD ↦ ?_,
    fun n ↦ hmem _, fun n ↦ hno _⟩
  · exact (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm)
  · exact disjoint_left.mp (hdis _) hn (mem_of_mem_nhds (hb.mem _))
  · exact (ha.tendsto_atTop.eventually (hb.eventually_subset hD)).mono
      fun n hn ↦ (hsub _).trans hn

/-- Strong local homogeneity and a torsion homeomorphism group force finiteness
in first-countable Hausdorff spaces. -/
theorem finite_of_firstCountable_slh_torsion {X : Type*} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] :
    Finite X := by
  suffices DiscreteTopology X from discrete_torsionHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨U, q, hd, hpu, ht, hq, hn⟩ := shrinking_neighbourhoods p hp
  choose f hf hr using fun n ↦ exists_local_nonreturn (q n) (hn n) (U n) (hq n) n
  obtain ⟨g, hg⟩ := exists_shrinking_patch p U hd hpu ht f hf
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have hm : MapsTo (f n) (U n) (U n) := by
    intro y hy
    by_contra h
    apply h
    rwa [(f n).injective (hf n _ h)]
  have same (i : ℕ) : g^[i] (q n) = (f n)^[i] (q n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n (hm.iterate i (mem_of_mem_nhds (hq n)))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (q n)))

end TopologyByExample.HomeoGroups

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountableLocalOrder
section _Consolidated_003

/-!
# Countable strongly locally homogeneous spaces and torsion

Split open sets successively, keeping the remaining pieces away from successive
points of an enumeration. The resulting pairwise disjoint family is locally
finite, so supported homeomorphisms can be combined by finite compositions
near each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem finite_patch {U : ℕ → Set X} (hd : Pairwise (Disjoint on U))
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) (N : ℕ) :
    ∃ g : X ≃ₜ X, (∀ n < N, EqOn g (f n) (U n)) ∧
      ∀ x, (∀ n < N, x ∉ U n) → g x = x := by
  induction N with
  | zero => exact ⟨Homeomorph.refl X, by simp, fun _ _ ↦ rfl⟩
  | succ N ih =>
    obtain ⟨g, hg, hfix⟩ := ih
    refine ⟨(f N).trans g, ?_, ?_⟩
    · intro n hn x hx
      rw [Homeomorph.trans_apply]
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hn) with rfl | hlt
      · exact hfix _ fun i hi hy ↦ disjoint_left.mp (hd hi.ne) hy (maps_patch_piece hf n hx)
      rw [hf _ _ (fun h ↦ disjoint_left.mp (hd hlt.ne) hx h)]
      exact hg n hlt hx
    · intro x hx
      rw [Homeomorph.trans_apply, hf _ _ (hx N (by omega))]
      exact hfix x fun n hn ↦ hx n (by omega)

private theorem continuous_local_patch {U : ℕ → Set X} (hd : Pairwise (Disjoint on U))
    (ht : ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) : Continuous (patchMap U f) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  obtain ⟨V, hv, ht'⟩ := ht x
  obtain ⟨N, hn⟩ := eventually_atTop.mp ht'
  obtain ⟨g, hg, hfix⟩ := finite_patch hd f hf N
  apply g.continuous.continuousAt.congr
  filter_upwards [hv] with y hy
  by_cases h : ∃ i, y ∈ U i
  · obtain ⟨i, hi⟩ := h
    have hlt : i < N := lt_of_not_ge fun he ↦ disjoint_left.mp (hn i he) hi hy
    exact (hg i hlt hi).trans (patchMap_apply hd f hi).symm
  push Not at h
  exact (hfix y fun n _ ↦ h n).trans (patchMap_fixed fun n ↦ hf n y (h n)).symm

/-- Patch homeomorphisms supported on pairwise disjoint, locally finite sets. -/
theorem exists_locally_finite_patch (U : ℕ → Set X) (hd : Pairwise (Disjoint on U))
    (ht : ∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) :
    ∃ g : X ≃ₜ X, ∀ n, EqOn g (f n) (U n) := by
  have hs : ∀ n x, x ∉ U n → (f n).symm x = x :=
    fun n x hx ↦ (f n).symm_apply_eq.mpr (hf n x hx).symm
  exact ⟨{
    toFun := patchMap U f
    invFun := patchMap U fun n ↦ (f n).symm
    left_inv := leftInverse_patchMap hd hf
    right_inv := leftInverse_patchMap hd (f := fun n ↦ (f n).symm) hs
    continuous_toFun := continuous_local_patch hd ht f hf
    continuous_invFun := continuous_local_patch hd ht (fun n ↦ (f n).symm) hs
  }, fun _ _ hx ↦ patchMap_apply hd f hx⟩

/-- Inside an open set without isolated points of a countable Hausdorff space,
there is an infinite locally finite family of pairwise disjoint nonempty opens. -/
theorem exists_locally_finite_pieces [Countable X] [T2Space X] (W : Set X)
    (hw : IsOpen W) (hne : W.Nonempty) (hn : ∀ x ∈ W, ¬ IsOpen ({x} : Set X)) :
    ∃ U : ℕ → Set X, Pairwise (Disjoint on U) ∧
      (∀ x : X, ∃ V ∈ 𝓝 x, ∀ᶠ n in atTop, Disjoint (U n) V) ∧
      ∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧ U n ⊆ W := by
  have : Nonempty X := hne.to_type
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let D := {A : Set X // IsOpen A ∧ A.Nonempty ∧ A ⊆ W}
  have fresh (A : D) (x : X) : ∃ y ∈ A.val, y ≠ x := by
    by_contra! h
    obtain ⟨y, hy⟩ := A.property.2.1
    have hx : x ∈ A.val := h y hy ▸ hy
    exact hn x (A.property.2.2 hx) ((Subset.antisymm
      (show A.val ⊆ {x} from fun z hz ↦ h z hz) (singleton_subset_iff.mpr hx)) ▸ A.property.1)
  have step (A : D) (n : ℕ) : ∃ (B C : D) (V : Set X), B.val ⊆ A.val ∧ C.val ⊆ A.val ∧
      Disjoint C.val B.val ∧ V ∈ 𝓝 (e n) ∧ Disjoint B.val V := by
    obtain ⟨x, hx, hxe⟩ := fresh A (e n)
    obtain ⟨y, hy, hyx⟩ := fresh A x
    obtain ⟨P, Q, hp, hq, hyp, hxq, hd⟩ := t2_separation hyx
    obtain ⟨R, V, hr, hv, hxr, hev, hd'⟩ := t2_separation hxe
    refine ⟨⟨A.val ∩ (Q ∩ R), A.property.1.inter (hq.inter hr), ⟨x, hx, hxq, hxr⟩,
        inter_subset_left.trans A.property.2.2⟩,
      ⟨A.val ∩ P, A.property.1.inter hp, ⟨y, hy, hyp⟩, inter_subset_left.trans A.property.2.2⟩,
      V, inter_subset_left, inter_subset_left, ?_, hv.mem_nhds hev, ?_⟩
    · exact hd.mono inter_subset_right (fun _ h ↦ h.2.1)
    · exact hd'.mono_left (fun _ h ↦ h.2.2)
  choose B C V hb hc hd hv hs using step
  let A : ℕ → D := Nat.rec ⟨W, hw, hne, Subset.rfl⟩ fun n a ↦ B a n
  have ha : Antitone (fun n ↦ (A n).val) := antitone_nat_of_succ_le (fun n ↦ hb (A n) n)
  let U (n : ℕ) := (C (A n) n).val
  have sub {i j : ℕ} (h : i < j) : U j ⊆ (B (A i) i).val :=
    (hc (A j) j).trans (ha (show i + 1 ≤ j from h))
  have sep {i j : ℕ} (h : i < j) : Disjoint (U i) (U j) :=
    (hd (A i) i).mono_right (sub h)
  refine ⟨U, fun i j hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm),
    fun x ↦ ?_, fun n ↦ (C (A n) n).property⟩
  obtain ⟨i, rfl⟩ := he x
  refine ⟨_, hv (A i) i, ?_⟩
  filter_upwards [eventually_gt_atTop i] with j hj
  exact (hs (A i) i).mono_left (sub hj)

/-- A countable Hausdorff strongly locally homogeneous space whose homeomorphisms
all have finite order must be finite. -/
theorem finite_of_countable_slh_torsion (X : Type*) [TopologicalSpace X] [T2Space X]
    [StronglyLocallyHomogeneousSpace X] [TorsionHomeomorphismGroup X] [Countable X] :
    Finite X := by
  suffices DiscreteTopology X from discrete_torsionHomeo_finite
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro p
  by_contra hp
  obtain ⟨W, hw, hpw, -, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out p univ isOpen_univ (mem_univ _)
  have hn (x : X) (hx : x ∈ W) : ¬ IsOpen ({x} : Set X) := by
    obtain ⟨f, hf, -⟩ := hm p hpw x hx
    intro ho
    rw [← hf] at ho
    exact hp (by simpa [Set.preimage_singleton] using ho.preimage f.continuous)
  obtain ⟨U, hd, ht, hu⟩ := exists_locally_finite_pieces W hw ⟨p, hpw⟩ hn
  choose q hq using fun n ↦ (hu n).2.1
  choose f hf hr using fun n ↦ exists_local_nonreturn (q n) (hn _ ((hu n).2.2 (hq n)))
    (U n) ((hu n).1.mem_nhds (hq n)) n
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd ht f hf
  obtain ⟨n, hpos, he⟩ := TorsionHomeomorphismGroup.out g
  have same (i : ℕ) : g^[i] (q n) = (f n)^[i] (q n) := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact hg n ((maps_patch_piece hf n).iterate i (hq n))
  exact hr n n hpos le_rfl ((same n).symm.trans (congrFun he (q n)))

end TopologyByExample.HomeoGroups

end
end _Consolidated_003
