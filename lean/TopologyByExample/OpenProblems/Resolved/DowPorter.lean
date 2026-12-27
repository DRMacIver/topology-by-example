/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.DowPorterClosed

/-!
# An R-closed space without a coarser minimal regular topology

TBE-OP-3706 asks whether an R-closed topology with a strictly coarser regular `T₁` topology has
exactly one coarser minimal regular topology. The answer is negative: the Dow–Porter space is
R-closed, and every regular `T₁` topology on it which is coarser than the given one has a strictly
coarser regular `T₁` topology.

If `m` is such a coarser topology then all clopen sets of the space are open for `m`. For some
finite level `n` there is a neighbourhood of the upper end `q n` for `m` which contains no
neighbourhood of the missing corner of the planks of the level `n`; otherwise the points `r` and `s`
would not be separated. Then adding these neighbourhoods of the corner to the neighbourhoods of
`q n` gives a strictly coarser regular topology.

The space and the result are due to A. Dow and J. Porter, *Embeddings in R-closed spaces*, as
reported in the survey of L. Friedler, M. Girou, D. Pettey and J. Porter, *A survey of R-, U-, and
CH-closed spaces*. The survey asks for the uniqueness under the assumption that a coarser minimal
regular topology exists; this is not answered here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DowPorter

/-! ### Coarsening a topology at a point -/

/-- The topology obtained by adding the sets `g a` to the neighbourhoods of `q`. -/
@[instance_reducible] private def coarsened {X ι : Type} (t : TopologicalSpace X) (q : X)
    (g : ι → Set X) [Nonempty ι] (hdir : ∀ a b, ∃ c, g c ⊆ g a ∩ g b) : TopologicalSpace X where
  IsOpen U := IsOpen U ∧ (q ∈ U → ∃ a, g a ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨Classical.arbitrary ι, subset_univ _⟩⟩
  isOpen_inter := by
    rintro U V ⟨hU, hU'⟩ ⟨hV, hV'⟩
    refine ⟨hU.inter hV, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU' h.1
    obtain ⟨b, hb⟩ := hV' h.2
    obtain ⟨c, hc⟩ := hdir a b
    exact ⟨c, hc.trans (inter_subset_inter ha hb)⟩
  isOpen_sUnion := by
    intro 𝒰 h
    refine ⟨isOpen_sUnion fun U hU ↦ (h U hU).1, ?_⟩
    rintro ⟨U, hU, hq⟩
    obtain ⟨a, ha⟩ := (h U hU).2 hq
    exact ⟨a, ha.trans (subset_sUnion_of_mem hU)⟩

/-- If the sets `g a` accumulate only at `q` and do not belong to all neighbourhoods of `q`, then
adding them to the neighbourhoods of `q` gives a strictly coarser regular topology. -/
theorem exists_coarser {X ι : Type} [t : TopologicalSpace X] [RegularSpace X] [T1Space X] (q : X)
    (g : ι → Set X) [Nonempty ι] (hdir : ∀ a b, ∃ c, g c ⊆ g a ∩ g b) (hg : ∀ a, IsOpen (g a))
    (hcl : ∀ a, IsClosed (insert q (g a)))
    (hsep : ∀ z, z ≠ q → ∃ a, ∃ V ∈ 𝓝 z, Disjoint V (g a))
    (hne : ∃ U, IsOpen U ∧ q ∈ U ∧ ∀ a, ¬ g a ⊆ U) :
    ∃ m : TopologicalSpace X, t < m ∧ @RegularSpace X m ∧ @T1Space X m := by
  have hm (U : Set X) : IsOpen[coarsened t q g hdir] U ↔ IsOpen U ∧ (q ∈ U → ∃ a, g a ⊆ U) :=
    Iff.rfl
  have hnhds {z : X} {W : Set X} : W ∈ @nhds X (coarsened t q g hdir) z ↔
      ∃ U ⊆ W, IsOpen[coarsened t q g hdir] U ∧ z ∈ U :=
    @mem_nhds_iff X (coarsened t q g hdir) _ _
  have hclosed {C : Set X} (h : IsOpen[coarsened t q g hdir] Cᶜ) :
      IsClosed[coarsened t q g hdir] C :=
    (@isOpen_compl_iff X _ (coarsened t q g hdir)).1 h
  refine ⟨coarsened t q g hdir, lt_of_le_of_ne (fun U hU ↦ hU.1) ?_, ?_, ?_⟩
  · intro h
    obtain ⟨U, hU, hq, hU'⟩ := hne
    rw [h] at hU
    obtain ⟨a, ha⟩ := ((hm U).1 hU).2 hq
    exact hU' a ha
  · refine @RegularSpace.of_exists_mem_nhds_isClosed_subset X (coarsened t q g hdir) fun z W hW ↦ ?_
    obtain ⟨U, hUW, hU, hz⟩ := hnhds.1 hW
    by_cases hzq : z = q
    · subst hzq
      obtain ⟨a, ha⟩ := hU.2 hz
      obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset (hU.1.mem_nhds hz)
      refine ⟨V ∪ insert z (g a), hnhds.2 ⟨interior V ∪ g a,
        union_subset_union interior_subset (subset_insert _ _), (hm _).2
          ⟨isOpen_interior.union (hg a), fun _ ↦ ⟨a, subset_union_right⟩⟩,
          Or.inl (mem_interior_iff_mem_nhds.2 hV)⟩, ?_, ?_⟩
      · refine hclosed ((hm _).2 ⟨(hVc.union (hcl a)).isOpen_compl, ?_⟩)
        exact fun h ↦ (h (Or.inr (mem_insert _ _))).elim
      · exact (union_subset hVU (insert_subset hz ha)).trans hUW
    · obtain ⟨a, V₁, hV₁, hd⟩ := hsep z hzq
      obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset (Filter.inter_mem
        (Filter.inter_mem (hU.1.mem_nhds hz) hV₁) (isOpen_compl_singleton.mem_nhds hzq))
      refine ⟨V, hnhds.2 ⟨interior V, interior_subset, (hm _).2
        ⟨isOpen_interior, fun h ↦ ((hVU (interior_subset h)).2 rfl).elim⟩,
          mem_interior_iff_mem_nhds.2 hV⟩, ?_, fun y hy ↦ hUW (hVU hy).1.1⟩
      refine hclosed ((hm _).2 ⟨hVc.isOpen_compl, fun _ ↦ ⟨a, ?_⟩⟩)
      exact fun y hy hyV ↦ hd.notMem_of_mem_left (hVU hyV).1.2 hy
  · refine @T1Space.mk X (coarsened t q g hdir) fun z ↦ hclosed ((hm _).2
      ⟨isOpen_compl_singleton, fun hqz ↦ ?_⟩)
    obtain ⟨a, V, hV, hd⟩ := hsep z fun h ↦ hqz h.symm
    exact ⟨a, fun y hy hyz ↦ hd.notMem_of_mem_left (mem_of_mem_nhds hV)
      (mem_singleton_iff.1 hyz ▸ hy)⟩

/-! ### Coarser topologies on the Dow–Porter space -/

open Space DeletedTychonoffPlank

section Coarser

variable {M : Type} [t : TopologicalSpace M] [RegularSpace M] [T1Space M] {f : Space → M}

/-- Clopen sets stay open in coarser regular topologies. -/
theorem isOpen_image_of_isClopen (hf : Continuous f) (hb : Function.Bijective f) {C : Set Space}
    (hC : IsClopen C) : IsOpen (f '' C) := by
  refine isOpen_iff_mem_nhds.2 ?_
  rintro _ ⟨p, hp, rfl⟩
  by_contra hn
  let 𝓕 : Filter Space := comap f (𝓝 (f p)) ⊓ 𝓟 Cᶜ
  have : 𝓕.NeBot := by
    refine inf_principal_neBot_iff.2 fun F ⟨U, hU, hUF⟩ ↦ ?_
    by_contra he
    refine hn (mem_of_superset hU fun y hy ↦ ?_)
    obtain ⟨x, rfl⟩ := hb.surjective y
    exact ⟨x, by_contra fun hx ↦ he ⟨x, hUF hy, hx⟩, rfl⟩
  obtain ⟨z, hz⟩ := exists_clusterPt 𝓕 fun F hF ↦ by
    obtain ⟨W, ⟨U, hU, hUW⟩, hWF⟩ := mem_inf_principal'.1 hF |> fun h ↦
      (⟨_, h, Subset.rfl⟩ : ∃ W ∈ comap f (𝓝 (f p)), W ⊆ Cᶜᶜ ∪ F)
    obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset hU
    refine ⟨f ⁻¹' interior V ∩ Cᶜ, Filter.inter_mem (mem_inf_of_left
      (preimage_mem_comap (interior_mem_nhds.2 hV))) (mem_inf_of_right (mem_principal_self _)),
        (isOpen_interior.preimage hf).inter hC.compl.isOpen, ?_⟩
    refine (closure_minimal (inter_subset_inter_left _ (preimage_mono interior_subset))
      ((hVc.preimage hf).inter hC.compl.isClosed)).trans fun x hx ↦ ?_
    exact (hWF (hUW (hVU hx.1))).resolve_left fun h ↦ h hx.2
  have h1 : ClusterPt (f z) (𝓝 (f p)) :=
    (hz.mono inf_le_left).map hf.continuousAt tendsto_comap
  have h2 : z = p := hb.injective (eq_of_nhds_neBot h1)
  have h3 : z ∈ Cᶜ := hC.compl.isClosed.closure_subset
    (mem_closure_iff_clusterPt.2 (hz.mono inf_le_right))
  exact h3 (h2 ▸ hp)

/-- The neighbourhood of the missing corner at the level `n`. -/
def tube (n : ℕ) (a : OmegaOne × ℕ) : Set Space :=
  cut (fun x _ m ↦ x ∉ core a.1 a.2 ∧ m = n) (fun _ ↦ False) False False

/-- An open set of points of the corkscrews is open in every coarser regular topology. -/
theorem image_mem_nhds (hf : Continuous f) (hb : Function.Bijective f) {U : Set Space}
    (hU : IsOpen U) {x : Plank} {k : ℤ} {n : ℕ∞} {h : x ∉ edge k ∧ Pres k n} (hz : pt x k n h ∈ U) :
    f '' U ∈ 𝓝 (f (pt x k n h)) := by
  obtain ⟨V, hV, hzV, hVU⟩ := exists_isClopen_subset hU h hz
  exact mem_of_superset ((isOpen_image_of_isClopen hf hb hV).mem_nhds (mem_image_of_mem f hzV))
    (image_mono hVU)

/-- No coarser regular topology is minimal. -/
theorem exists_coarser_of_continuous (hf : Continuous f) (hb : Function.Bijective f) :
    ∃ m : TopologicalSpace M, t < m ∧ @RegularSpace M m ∧ @T1Space M m := by
  obtain ⟨n, U, hU, hqU, hne⟩ : ∃ n U, IsOpen U ∧ f (q n) ∈ U ∧ ∀ a, ¬ f '' tube n a ⊆ U := by
    by_contra! hall
    have hrs : f s ≠ f r := fun h ↦ by simpa using hb.injective h
    obtain ⟨S, R, hS, hR, hsS, hrR, hd⟩ := t2_separation hrs
    obtain ⟨-, N, -, hN⟩ := (hS.preimage hf).2.2.1 hsS
    obtain ⟨K, hK⟩ := (hR.preimage hf).2.2.2 hrR
    let n := max N (-K).toNat
    obtain ⟨⟨α, i⟩, ha⟩ := hall n S hS (hN n (le_max_left _ _))
    obtain ⟨β, hβ⟩ := exists_gt α
    have hp : Pres (-n) (n : ℕ∞) := by
      rw [Pres, Nat.cast_le]
      omega
    have h1 : place (-n) (mkCoe β ((i + 1 : ℕ) : OnePoint ℕ), (n : ℕ∞)) ∈ tube n (α, i) :=
      (place_mem_cut hp).2 ⟨mkCoe_notMem_core hβ (Nat.lt_succ_self i), rfl⟩
    exact hd.notMem_of_mem_left (ha (mem_image_of_mem f h1)) (hK (-n) (by omega) _)
  have hopen (a : OmegaOne × ℕ) : IsOpen (tube n a) :=
    isOpen_cut (fun k ↦ ((isCompact_core _ _).isClosed.isOpen_compl.preimage continuous_fst).inter
      (isClopen_eq n).isOpen) (fun _ ↦ False.elim) False.elim False.elim
  have hlevel (z : Space) (hz : z ∉ level n) : f '' (level n)ᶜ ∈ 𝓝 (f z) :=
    (isOpen_image_of_isClopen hf hb (isClopen_level n).compl).mem_nhds (mem_image_of_mem f hz)
  have hsub (a : OmegaOne × ℕ) : tube n a ⊆ level n :=
    cut_mono (fun _ _ _ _ _ h ↦ h.2) (fun _ ↦ False.elim) id id
  have hmem {z : Space} {A B : Set Space} (hA : f '' A ∈ 𝓝 (f z)) (hAB : Disjoint A B) :
      ∃ V ∈ 𝓝 (f z), Disjoint V (f '' B) :=
    ⟨_, hA, (disjoint_image_iff hb.injective).2 hAB⟩
  refine exists_coarser (f (q n)) (fun a ↦ f '' tube n a) ?_ (fun a ↦ ?_) (fun a ↦ ?_) ?_
    ⟨U, hU, hqU, hne⟩
  · intro a b
    refine ⟨(max a.1 b.1, max a.2 b.2), ?_⟩
    rw [← image_inter hb.injective]
    refine image_mono (subset_inter ?_ ?_) <;>
      refine cut_mono (fun _ _ _ _ _ h ↦ ⟨fun hx ↦ h.1 (core_mono ?_ ?_ hx), h.2⟩)
        (fun _ ↦ id) id id
    exacts [le_max_left _ _, le_max_left _ _, le_max_right _ _, le_max_right _ _]
  · refine isOpen_iff_mem_nhds.2 ?_
    rintro _ ⟨z, hz, rfl⟩
    cases z with
    | pt x k m h => exact image_mem_nhds hf hb (hopen a) hz
    | q m => exact hz.elim
    | s => exact hz.elim
    | r => exact hz.elim
  · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
    obtain ⟨z, rfl⟩ := hb.surjective y
    have hz : z ≠ q n := fun h ↦ hy (Or.inl (h ▸ rfl))
    have hz' : z ∉ tube n a := fun h ↦ hy (Or.inr (mem_image_of_mem f h))
    have key {A : Set Space} (hA : f '' A ∈ 𝓝 (f z)) (h1 : q n ∉ A) (h2 : Disjoint A (tube n a)) :
        (insert (f (q n)) (f '' tube n a))ᶜ ∈ 𝓝 (f z) := by
      refine mem_of_superset hA ?_
      rintro _ ⟨w, hw, rfl⟩ (h | ⟨w', hw', h⟩)
      · exact h1 (hb.injective h ▸ hw)
      · exact h2.notMem_of_mem_left hw (hb.injective h ▸ hw')
    by_cases hzl : z ∈ level n
    · cases z with
      | pt x k m h =>
        have h1 : IsOpen (cut (fun x _ m ↦ x ∈ core a.1 a.2 ∨ m ≠ n) (fun _ ↦ False) False
            False) :=
          isOpen_cut (fun k ↦ ((isOpen_core a.1 a.2).preimage continuous_fst).union
            (isClopen_eq n).compl.isOpen) (fun _ ↦ False.elim) False.elim False.elim
        refine key (image_mem_nhds hf hb h1 (by_contra fun h3 ↦ hz' ?_)) id ?_
        · exact not_or.1 h3 |>.imp id not_not.1
        · refine Set.disjoint_left.2 fun w hw hw' ↦ ?_
          cases w with
          | pt x k m h => exact hw.elim hw'.1 fun h ↦ h hw'.2
          | q m => exact hw
          | s => exact hw
          | r => exact hw
      | q m => exact (hz (congrArg q hzl)).elim
      | s => exact hzl.elim
      | r => exact hzl.elim
    · exact key (hlevel z hzl) (fun h ↦ h rfl)
        (disjoint_compl_left_iff_subset.2 (hsub a))
  · intro y hy
    obtain ⟨z, rfl⟩ := hb.surjective y
    by_cases hzl : z ∈ level n
    · cases z with
      | pt x k m h =>
        obtain ⟨α, i, hx⟩ := exists_mem_core x
        have h1 : IsOpen (cut (fun x _ _ ↦ x ∈ core α i) (fun _ ↦ False) False False) :=
          isOpen_cut (fun k ↦ (isOpen_core α i).preimage continuous_fst) (fun _ ↦ False.elim)
            False.elim False.elim
        refine ⟨(α, i), hmem (image_mem_nhds hf hb h1 hx) (Set.disjoint_left.2 fun w hw hw' ↦ ?_)⟩
        cases w with
        | pt x k m h => exact hw'.1 hw
        | q m => exact hw
        | s => exact hw
        | r => exact hw
      | q m => exact (hy (congrArg f (congrArg q hzl))).elim
      | s => exact hzl.elim
      | r => exact hzl.elim
    · exact ⟨(⊥, 0), hmem (hlevel z hzl) (disjoint_compl_left_iff_subset.2 (hsub _))⟩

end Coarser

/-- **TBE-OP-3706** has a negative answer: the Dow–Porter space is R-closed, has a strictly coarser
regular `T₁` topology and has no coarser minimal regular topology. -/
theorem not_op3706 : ¬ PearlTopologyProceedings1.PearlC63RClosedUniqueCoarserMinimalRegular := by
  intro h
  have key (t₀ m : TopologicalSpace Space) (h₀ : t₀ = instTopologicalSpace) (hm : t₀ ≤ m)
      (hr : @RegularSpace Space m) (ht : @T1Space Space m) :
      ∃ m' : TopologicalSpace Space, m < m' ∧ @RegularSpace Space m' ∧ @T1Space Space m' :=
    @exists_coarser_of_continuous Space m hr ht id (continuous_id_iff_le.2 (h₀ ▸ hm))
      Function.bijective_id
  obtain ⟨m, ⟨hm, hr, ht, hmin⟩, -⟩ := h Space
    ⟨inferInstance, inferInstance, fun Y _ e _ _ he ↦ isClosed_range he⟩
    (key _ _ rfl le_rfl inferInstance inferInstance)
  obtain ⟨m', hm', hr', ht'⟩ := key _ m rfl hm hr ht
  exact hm'.ne (hmin m' hm'.le hr' ht').symm

end TopologyByExample.OpenProblems.Resolved.DowPorter

end
