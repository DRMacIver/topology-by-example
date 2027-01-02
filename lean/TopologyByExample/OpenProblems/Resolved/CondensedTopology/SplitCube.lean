/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitTower
public import TopologyByExample.Theorems.Sapirovskii.Mapping
import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.SparseTwin083
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas

/-!
# Convergent sequences above a Cantor cube

A section of a minimal closed surjection onto a Cantor cube need not be
continuous. For any open set, however, a dense family of finite cylinders
decides membership in the inverse image under the section. The countable
chain condition gives countably many coordinates for these decisions on
a dense open set. An ultrafilter containing the dense open sets then
allows simultaneous use of these decisions for every basic open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Filter Function Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.CondensedTopology.OpenSplit

open Sapirovskii

variable {ι J : Type} {Λ : ℕ → Type} [∀ n, LinearOrder (Λ n)]

/-- Choose distinct coordinates eventually outside each of the countable
supports, for any family indexed by at most the size of the cube index. -/
theorem ProductBound.escape (p : ProductBound (#ι) Λ)
    (hj : #J ≤ #ι) (S : J → Set ι) (hs : ∀ j, (S j).Countable) :
    ∃ t : ℕ → ι, Injective t ∧ ∀ j, ∀ᶠ n in atTop, t n ∉ S j := by
  have hk := (p.regular 0).aleph0_lt.trans (p.small 0)
  have hle : #(Σ n, Λ n) ≤ #ι := by
    rw [mk_sigma]
    refine (sum_le_mk_mul_iSup _).trans ?_
    rw [mk_nat]
    exact (mul_le_mul' hk.le (ciSup_le' fun n ↦ (p.small n).le)).trans_eq (mul_eq_self hk.le)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  have step (j : J) (n : ℕ) : ∃ b : Λ n, ∀ i : Λ n, e ⟨n, i⟩ ∈ S j → i < b := by
    have hi : Injective fun i : Λ n ↦ e ⟨n, i⟩ := e.injective.comp sigma_mk_injective
    exact (p.regular n).exists_gt _
      ((le_aleph0_iff_set_countable.2 ((hs j).preimage hi)).trans_lt (p.regular n).aleph0_lt)
  choose g hg using step
  obtain ⟨f, hf⟩ := p.bound hj g
  refine ⟨fun n ↦ e ⟨n, f n⟩, fun _ _ h ↦ congrArg Sigma.fst (e.injective h), fun j ↦ ?_⟩
  exact (hf j).mono fun n hn h ↦ hn.not_ge (hg j n _ h).le

variable {X : Type} [TopologicalSpace X] [CompactSpace X]

/-- A section of a minimal compact domain over the cube can be restricted
on any given open set to decide one specified membership question. -/
private theorem section_decisions {p : X → ι → Bool} (hp : Continuous p) (hs : Surjective p) :
    ∃ f : (ι → Bool) → X, RightInverse f p ∧
      ∀ U : Set X, IsOpen U → ∀ W : Set (ι → Bool), IsOpen W → W.Nonempty →
        ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧ (V ⊆ f ⁻¹' U ∨ Disjoint V (f ⁻¹' U)) := by
  obtain ⟨K, hk, he, hm⟩ := CompactHausdorff.exists_minimal_closed_surj hp hs
  have pre (t : ι → Bool) : ∃ x ∈ K, p x = t := show t ∈ p '' K from he.symm ▸ mem_univ t
  choose f hf hq using pre
  refine ⟨f, hq, fun U hu W hw hn ↦ ?_⟩
  by_cases hd : Disjoint W (f ⁻¹' U)
  · exact ⟨W, Subset.rfl, hw, hn, .inr hd⟩
  obtain ⟨y, hyw, hyu⟩ := not_disjoint_iff.1 hd
  let C := K \ (U ∩ p ⁻¹' W)
  have hc : IsClosed C := hk.sdiff (hu.inter (hw.preimage hp))
  have hne : (p '' C)ᶜ.Nonempty := by
    refine nonempty_compl.2 fun h ↦ ?_
    have hfy : f y ∈ C := (hm C hc sdiff_subset h).symm ▸ hf y
    exact hfy.2 ⟨hyu, show p (f y) ∈ W by rwa [hq]⟩
  have hd' (t) (ht : t ∈ (p '' C)ᶜ) : f t ∈ U ∩ p ⁻¹' W :=
    by_contra fun h ↦ ht ⟨f t, ⟨hf t, h⟩, hq t⟩
  refine ⟨_, ?_, (hc.isCompact.image hp).isClosed.isOpen_compl, hne,
    .inl fun t ht ↦ (hd' t ht).1⟩
  exact fun t ht ↦ hq t ▸ (show p (f t) ∈ W from (hd' t ht).2)

open scoped Classical in
/-- Flip one coordinate of a point of a Cantor cube. -/
def toggle (j : ι) (t : ι → Bool) : ι → Bool :=
  fun i ↦ if i = j then !(t i) else t i

private theorem support {D : Set (ι → Bool)}
    (h : ∀ W : Set (ι → Bool), IsOpen W → W.Nonempty →
      ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧ (V ⊆ D ∨ Disjoint V D)) :
    ∃ S : Set ι, S.Countable ∧ ∀ᶠ t in residual (ι → Bool),
      t ∈ D → ∀ j ∉ S, toggle j t ∈ D := by
  let F : Set (Set (ι → Bool)) := {A | IsOpen A ∧ A.Nonempty ∧
    (A ⊆ D ∨ Disjoint A D) ∧ ∃ s : Finset ι, ∀ t ∈ A, ∀ j ∉ s, toggle j t ∈ A}
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hcount : M.Countable :=
    ccc_pi_of_separable (Y := fun _ : ι ↦ Bool) M (fun _ ha ↦ ⟨(hm ha).1, (hm ha).2.1⟩) hd
  have dense : Dense (⋃₀ M) := by
    refine dense_iff_inter_open.2 fun W hw hn ↦ ?_
    obtain ⟨V, hvw, hv, ⟨t, ht⟩, hdec⟩ := h W hw hn
    obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.1 hv t ht
    let A := (s : Set ι).pi u
    have hta : t ∈ A := fun i hi ↦ (hu i hi).2
    have hA : A ∈ F := by
      refine ⟨isOpen_set_pi s.finite_toSet (fun i hi ↦ (hu i hi).1), ⟨t, hta⟩,
        hdec.imp (hsub.trans ·) (fun d ↦ d.mono_left hsub), s, ?_⟩
      intro x hx j hj i hi
      have hne : i ≠ j := fun e ↦ hj (e ▸ hi)
      simpa [toggle, hne] using hx i hi
    by_contra hmiss
    have ham := hmax A hA fun B hb ↦ disjoint_left.2 fun x hxa hxb ↦
      hmiss ⟨x, hvw (hsub hxa), mem_sUnion_of_mem hxb hb⟩
    exact hmiss ⟨t, hvw ht, mem_sUnion_of_mem hta ham⟩
  have : Countable M := hcount.to_subtype
  choose s hs using fun A : M ↦ (hm A.property).2.2.2
  refine ⟨⋃ A : M, (s A : Set ι), countable_iUnion fun A ↦ (s A).countable_toSet, ?_⟩
  filter_upwards [residual_of_dense_open (isOpen_sUnion fun A ha ↦ (hm ha).1) dense] with t ht
  obtain ⟨A, ha, hta⟩ := ht
  intro htd j hj
  have hsub := (hm ha).2.2.1.resolve_right (not_disjoint_iff.2 ⟨t, hta, htd⟩)
  exact hsub (hs ⟨A, ha⟩ t hta j (fun h ↦ hj (mem_iUnion.2 ⟨⟨A, ha⟩, h⟩)))

variable [T2Space X]

/-- A compact space of weight at most the number of coordinates, mapping
onto the cube, has an ordinary injective convergent sequence under the
product bound. -/
theorem ProductBound.of_cube (P : ProductBound (#ι) Λ) (hw : topWeight X ≤ #ι)
    {p : X → ι → Bool} (hp : Continuous p) (hs : Surjective p) :
    HasNontrivialConvergentSequence X := by
  obtain ⟨B, hb, hcard⟩ := Nyikos.exists_basis X
  obtain ⟨f, hf, hd⟩ := section_decisions hp hs
  choose S hcount hS using fun U : B ↦ support (hd U.val (hb.isOpen U.property))
  obtain ⟨a, ha, he⟩ := P.escape (hcard.trans_le hw) S hcount
  have : NeBot (residual (ι → Bool)) :=
    forall_mem_nonempty_iff_neBot.1 fun _ h ↦ (dense_of_mem_residual h).nonempty
  let u := Ultrafilter.of (residual (ι → Bool))
  let x := (u.map f).lim
  let g (n : ℕ) := f ∘ toggle (a n)
  let y (n : ℕ) := (u.map (g n)).lim
  have hx : Tendsto f (u : Filter (ι → Bool)) (𝓝 x) := (u.map f).le_nhds_lim
  have hy (n) : Tendsto (g n) (u : Filter (ι → Bool)) (𝓝 (y n)) :=
    (u.map (g n)).le_nhds_lim
  refine ⟨y, x, ?_, tendsto_def.2 fun U hu ↦ ?_⟩
  · intro n m h
    by_contra hne
    have hbit (k : ℕ) : ∀ᶠ t in (u : Filter (ι → Bool)),
        toggle (a k) t (a n) = p (y k) (a n) := by
      have ho : IsOpen {z : ι → Bool | z (a n) = p (y k) (a n)} :=
        (isOpen_discrete {p (y k) (a n)}).preimage (continuous_apply (A := fun _ : ι ↦ Bool) (a n))
      filter_upwards [(hy k).eventually ((ho.preimage hp).mem_nhds
        (show y k ∈ p ⁻¹' {z : ι → Bool | z (a n) = p (y k) (a n)} from rfl))] with t ht
      change p (f (toggle (a k) t)) (a n) = _ at ht
      rwa [hf _] at ht
    obtain ⟨t, htn, htm⟩ := ((hbit n).and (hbit m)).exists
    rw [h, ← htm] at htn
    simp [toggle, ha.ne hne] at htn
  obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_closure_subset hu
  filter_upwards [he ⟨V, hv⟩] with n hn
  have hevent : ∀ᶠ t in (u : Filter (ι → Bool)), g n t ∈ V := by
    filter_upwards [(hS ⟨V, hv⟩).filter_mono (Ultrafilter.of_le _),
      hx.eventually ((hb.isOpen hv).mem_nhds hxv)] with t ht htf
    exact ht htf (a n) hn
  exact hsub (isClosed_closure.mem_of_tendsto (hy n)
    (hevent.mono fun _ h ↦ subset_closure h))

omit [CompactSpace X] [T2Space X] in
private theorem weight_subtype (F : Set X) : topWeight F ≤ topWeight X := by
  obtain ⟨B, hb, hcard⟩ := Nyikos.exists_basis X
  exact (Nyikos.topWeight_le (isTopologicalBasis_subtype hb (· ∈ F))).trans
    (mk_image_le.trans_eq hcard)

/-- If a compactum of small weight has no ordinary convergent sequence, the
product bound forces small local π-bases somewhere in every closed subspace. -/
theorem ProductBound.smallPi [LinearOrder ι] [WellFoundedLT ι] (P : ProductBound (#ι) Λ)
    (hi : IsRegularIndex ι) (hw : topWeight X ≤ #ι) (hn : ¬ HasNontrivialConvergentSequence X) :
    SmallPi (#ι) X := by
  intro F hf hne
  have : CompactSpace F := isCompact_iff_compactSpace.1 hf.isCompact
  have := hne.to_subtype
  by_contra! h
  obtain ⟨Y, hY, p, hp, hs⟩ :=
    exists_isClosed_surjective_cantorCube_of_le_topPiCharacterAt (X := F) hi
      (fun x ↦ le_topPiCharacterAt_iff.2 (h x))
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  obtain ⟨f, x, hinj, ht⟩ :=
    (P.of_cube ((weight_subtype Y).trans ((weight_subtype F).trans hw)) hp hs).out
  exact hn ⟨_, x.val.val, Subtype.val_injective.comp (Subtype.val_injective.comp hinj),
    (continuous_subtypeVal.tendsto _).comp ((continuous_subtypeVal.tendsto _).comp ht)⟩

/-- The combined topological consequence of the tower and product hypotheses. -/
theorem Tower.hasSequence [Infinite X] [LinearOrder ι] [WellFoundedLT ι]
    [∀ n, WellFoundedLT (Λ n)] (T : Tower ι) (hi : IsRegularIndex ι)
    (p : ProductBound (#ι) Λ) (hw : topWeight X ≤ #ι) : HasNontrivialConvergentSequence X := by
  by_contra hn
  exact hn (T.convergent hi p hw (p.smallPi hi hw hn))

end TopologyByExample.OpenProblems.CondensedTopology.OpenSplit
