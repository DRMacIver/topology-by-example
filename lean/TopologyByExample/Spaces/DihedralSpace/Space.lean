/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.DihedralSpace.Code
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas

/-!
# A compact space whose homeomorphisms are the maps `x ↦ ±x + k`

Embed the integers in the `2`-adic integers and let `φ` be the equivariant code of
`exists_code`. Call a set `Y` of integers closed if it is the whole set or if its accumulation
points in the `2`-adic integers form a finite set of generic points whose codes belong to `Y`. This
is a compact `T₁` topology on the integers, and its homeomorphisms are exactly the maps
`x ↦ ± x + k`. So the homeomorphism group is countable, it contains translations of infinite
order, and any two points are interchanged by a homeomorphism. The set of all integers accumulates
at every point of the `2`-adic integers, so it is not the union of two smaller closed sets.

A compact set other than the whole space is nowhere dense in the `2`-adic integers, while a closed
set other than the whole space has countable closure there. It follows from Baire's theorem that
the translation by `n` converges, along the filter of the complements of the nowhere dense sets of
integers `n`, to every homeomorphism in the compact-open topology. As that topology is `T₁`,
the homeomorphism group is not a topological group.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology
open scoped Pointwise

namespace TopologyByExample

namespace DihedralSpace

/-! ### Accumulation points -/

/-- The accumulation points of a set of integers in the `2`-adic integers. -/
private def lim (Y : Set ℤ) : Set ℤ_[2] :=
  {m | MapClusterPt m (cofinite ⊓ 𝓟 Y) (fun n : ℤ ↦ (n : ℤ_[2]))}

private theorem lim_mono {Y Z : Set ℤ} (h : Y ⊆ Z) : lim Y ⊆ lim Z := fun _ hm ↦
  ClusterPt.mono hm (map_mono (inf_le_inf_left _ (principal_mono.2 h)))

private theorem lim_union (Y Z : Set ℤ) : lim (Y ∪ Z) = lim Y ∪ lim Z := by
  ext m
  change ClusterPt m (map _ (cofinite ⊓ 𝓟 (Y ∪ Z))) ↔
    ClusterPt m (map _ (cofinite ⊓ 𝓟 Y)) ∨ ClusterPt m (map _ (cofinite ⊓ 𝓟 Z))
  rw [← sup_principal, inf_sup_left, Filter.map_sup, clusterPt_sup]

private theorem lim_finite {Y : Set ℤ} (h : Y.Finite) : lim Y = ∅ := by
  have h1 : (cofinite ⊓ 𝓟 Y : Filter ℤ) = ⊥ := by
    rw [← disjoint_iff, disjoint_principal_right]
    exact h.compl_mem_cofinite
  refine eq_empty_iff_forall_notMem.2 fun m hm ↦ ?_
  have h2 : ClusterPt m (map (fun n : ℤ ↦ (n : ℤ_[2])) (cofinite ⊓ 𝓟 Y)) := hm
  rw [h1, Filter.map_bot] at h2
  exact h2.neBot.ne (inf_bot_eq _)

private theorem lim_subset {D : Set ℤ} {m : ℤ_[2]}
    (h : Tendsto (fun n : ℤ ↦ (n : ℤ_[2])) (cofinite ⊓ 𝓟 D) (𝓝 m)) : lim D ⊆ {m} :=
  fun _ hx ↦ eq_of_nhds_neBot (ClusterPt.mono hx h).neBot

private theorem lim_preimage (g : Dih) {Y : Set ℤ} {m : ℤ_[2]}
    (h : m ∈ lim ((fun n : ℤ ↦ g • n) ⁻¹' Y)) : g • m ∈ lim Y := by
  have hc : Continuous fun x : ℤ_[2] ↦ g • x := by
    simp only [Dih.smul_def]
    fun_prop
  have h1 := MapClusterPt.continuousAt_comp hc.continuousAt h
  have h2 : ((fun x : ℤ_[2] ↦ g • x) ∘ fun n : ℤ ↦ (n : ℤ_[2])) =
      (fun n : ℤ ↦ (n : ℤ_[2])) ∘ fun n : ℤ ↦ g • n :=
    funext fun n ↦ (Dih.cast_smul g n).symm
  rw [h2] at h1
  refine ClusterPt.mono h1 ?_
  rw [← Filter.map_map]
  refine map_mono (le_inf ?_ ?_)
  · exact (MulAction.injective g).tendsto_cofinite.mono_left inf_le_left
  · have h3 : Tendsto (fun n : ℤ ↦ g • n) (𝓟 ((fun n : ℤ ↦ g • n) ⁻¹' Y)) (𝓟 Y) :=
      tendsto_principal_principal.2 fun _ h ↦ h
    exact h3.mono_left inf_le_right

/-! ### The space -/

variable (φ : ℤ_[2] → ℤ)

/-- The closed sets other than the whole space. -/
private def Small (Y : Set ℤ) : Prop :=
  (lim Y).Finite ∧ lim Y ⊆ generic ∧ ∀ m ∈ lim Y, φ m ∈ Y

private theorem small_finite {Y : Set ℤ} (h : Y.Finite) : Small φ Y := by
  simp [Small, lim_finite h]

private theorem small_sInter (A : Set (Set ℤ)) (hA : ∀ Y ∈ A, Y = univ ∨ Small φ Y) :
    ⋂₀ A = univ ∨ Small φ (⋂₀ A) := by
  by_cases h : ∃ Y ∈ A, Y ≠ univ
  · obtain ⟨Y, hY, hne⟩ := h
    have hS : Small φ Y := (hA Y hY).resolve_left hne
    have hsub := lim_mono (sInter_subset_of_mem hY)
    refine Or.inr ⟨hS.1.subset hsub, hsub.trans hS.2.1, fun m hm Z hZ ↦ ?_⟩
    rcases hA Z hZ with rfl | h
    · exact mem_univ _
    · exact h.2.2 m (lim_mono (sInter_subset_of_mem hZ) hm)
  · push Not at h
    exact Or.inl (sInter_eq_univ.2 h)

private theorem small_union (Y Z : Set ℤ) (hY : Y = univ ∨ Small φ Y)
    (hZ : Z = univ ∨ Small φ Z) : Y ∪ Z = univ ∨ Small φ (Y ∪ Z) := by
  rcases hY with rfl | hY
  · exact Or.inl (univ_union _)
  rcases hZ with rfl | hZ
  · exact Or.inl (union_univ _)
  refine Or.inr ⟨?_, ?_, fun m hm ↦ ?_⟩
  · rw [lim_union]; exact hY.1.union hZ.1
  · rw [lim_union]; exact union_subset hY.2.1 hZ.2.1
  · rw [lim_union] at hm
    exact hm.imp (hY.2.2 m) (hZ.2.2 m)

/-- The integers with the topology determined by the code `φ`. -/
private def Pt (_ : ℤ_[2] → ℤ) : Type := ℤ

private instance : TopologicalSpace (Pt φ) :=
  TopologicalSpace.ofClosed {Y : Set ℤ | Y = univ ∨ Small φ Y}
    (Or.inr (small_finite φ finite_empty)) (small_sInter φ)
    (fun Y hY Z hZ ↦ small_union φ Y Z hY hZ)

variable {φ}

private theorem isClosed_iff {Y : Set (Pt φ)} :
    IsClosed Y ↔ Y = univ ∨ Small φ Y := by
  rw [← isOpen_compl_iff]
  change Yᶜᶜ ∈ {Y : Set ℤ | Y = univ ∨ Small φ Y} ↔ _
  rw [compl_compl]
  rfl

private instance : T1Space (Pt φ) :=
  ⟨fun x ↦ isClosed_iff.2 (Or.inr (small_finite φ (finite_singleton (x : ℤ))))⟩

/-- A convergent set of integers, together with the code of its limit, is closed. -/
private theorem small_insert {D E : Set ℤ} {m : ℤ_[2]} (hm : m ∈ generic)
    (h : Tendsto (fun n : ℤ ↦ (n : ℤ_[2])) (cofinite ⊓ 𝓟 D) (𝓝 m)) (hE : E ⊆ D) :
    Small φ (E ∪ {φ m}) := by
  have h1 : lim (E ∪ {φ m}) ⊆ {m} := by
    rw [lim_union, lim_finite (finite_singleton _), union_empty]
    exact (lim_mono hE).trans (lim_subset h)
  refine ⟨(finite_singleton m).subset h1, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rw [h1 hx]; exact hm
  · rw [h1 hx]; exact Or.inr rfl

private instance : CompactSpace (Pt φ) := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun u _ ↦ ?_⟩
  rcases u.le_cofinite_or_eq_pure with hu | ⟨x, hx⟩
  · let v : Ultrafilter ℤ := u
    obtain ⟨m, hm⟩ :=
      exists_clusterPt_of_compactSpace (map (fun n : ℤ ↦ (n : ℤ_[2])) (v : Filter ℤ))
    refine ⟨φ m, mem_univ _, fun W hW ↦ ?_⟩
    obtain ⟨V, hVW, hV, hmV⟩ := mem_nhds_iff.1 hW
    refine mem_of_superset ?_ hVW
    by_contra hVu
    have h1 : Vᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.2 hVu
    have h2 : m ∈ lim Vᶜ := ClusterPt.mono hm (map_mono (le_inf hu (le_principal_iff.2 h1)))
    rcases isClosed_iff.1 hV.isClosed_compl with h3 | h3
    · exact (h3 ▸ mem_univ (φ m) : (φ m : ℤ) ∈ Vᶜ) hmV
    · exact h3.2.2 m h2 hmV
  · exact ⟨x, mem_univ _, hx ▸ pure_le_nhds x⟩

/-! ### The homeomorphisms -/

/-- The homeomorphism given by an element of the group. -/
private def act (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x) (g : Dih) :
    Pt φ ≃ₜ Pt φ where
  toEquiv := (MulAction.toPerm g : Equiv.Perm ℤ)
  continuous_toFun := continuous_act hφ g
  continuous_invFun := continuous_act hφ g⁻¹
where
  continuous_act (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x) (g : Dih) :
      Continuous (X := Pt φ) (Y := Pt φ) fun x : ℤ ↦ g • x := by
    refine continuous_iff_isClosed.2 fun Y hY ↦ isClosed_iff.2 ?_
    rcases isClosed_iff.1 hY with rfl | hY
    · exact Or.inl rfl
    · have h1 : ∀ m ∈ lim ((fun n : ℤ ↦ g • n) ⁻¹' Y), m ∈ generic := fun m hm ↦ by
        have := smul_mem g⁻¹ _ (hY.2.1 (lim_preimage g hm))
        rwa [inv_smul_smul] at this
      refine Or.inr ⟨(hY.1.preimage (MulAction.injective g).injOn).subset
        fun m hm ↦ lim_preimage g hm, h1, fun m hm ↦ ?_⟩
      change g • φ m ∈ Y
      rw [← hφ m (h1 m hm) g]
      exact hY.2.2 _ (lim_preimage g hm)

private theorem not_cofinite {D : Set ℤ} {m : ℤ_[2]}
    (h : Tendsto (fun n : ℤ ↦ (n : ℤ_[2])) (cofinite ⊓ 𝓟 D) (𝓝 m)) : Dᶜ.Infinite := fun hf ↦ by
  have h1 : Tendsto (fun n : ℤ ↦ (n : ℤ_[2])) cofinite (𝓝 m) :=
    h.mono_left (le_inf le_rfl (le_principal_iff.2 (mem_cofinite.2 hf)))
  have h2 := h1.comp (add_left_injective (1 : ℤ)).tendsto_cofinite
  have h3 := tendsto_nhds_unique h2 ((h1.add_const 1).congr fun n ↦ by simp)
  exact one_ne_zero (left_eq_add.1 h3)

/-- Every homeomorphism belongs to the group. -/
private theorem exists_act
    (hφ : ∀ h : Equiv.Perm ℤ, (∀ g : Dih, ∃ p : ℤ, h p ≠ g • p) →
      ∃ m ∈ generic, ∃ e, Moves h m e ∧ (e ∈ generic → h (φ m) ≠ φ e))
    (h : Pt φ ≃ₜ Pt φ) : ∃ g : Dih, ∀ p : ℤ, h p = g • p := by
  by_contra! hh
  obtain ⟨m, hm, e, ⟨D, hD, hDm, hDe⟩, hne⟩ := hφ h.toEquiv hh
  let q : ℤ := h.symm (φ e)
  let C : Set ℤ := D \ {q} ∪ {φ m}
  have hC : IsClosed (X := Pt φ) C :=
    isClosed_iff.2 (Or.inr (small_insert hm hDm sdiff_subset))
  have hCne : C ≠ univ := fun h0 ↦ by
    refine not_cofinite hDm ((finite_singleton (φ m)).subset fun x hx ↦ ?_)
    exact (h0 ▸ mem_univ x : x ∈ C).resolve_left fun h1 ↦ hx h1.1
  have hhC : Small φ (h '' C) := by
    refine (isClosed_iff.1 (h.isClosed_image.2 hC)).resolve_left fun h0 ↦ hCne ?_
    rw [← image_univ_of_surjective h.surjective] at h0
    exact h.injective.image_injective h0
  have hinf : (cofinite ⊓ 𝓟 (D \ {q}) : Filter ℤ).NeBot :=
    (hD.sdiff (finite_singleton q)).cofinite_inf_principal_neBot
  have he : e ∈ lim (h '' C) := by
    have h1 : MapClusterPt e (cofinite ⊓ 𝓟 (D \ {q}))
        ((fun n : ℤ ↦ (n : ℤ_[2])) ∘ fun n : ℤ ↦ (h n : ℤ)) :=
      (hDe.mono_left (inf_le_inf_left _ (principal_mono.2 sdiff_subset))).mapClusterPt
    refine ClusterPt.mono h1 ?_
    refine (Filter.map_map (m := fun n : ℤ ↦ (h n : ℤ))
      (m' := fun n : ℤ ↦ (n : ℤ_[2]))).ge.trans (map_mono (le_inf ?_ ?_))
    · exact h.injective.tendsto_cofinite.mono_left inf_le_left
    · have h2 : Tendsto (fun n : ℤ ↦ (h n : ℤ)) (𝓟 (D \ {q})) (𝓟 (h '' C)) :=
        tendsto_principal_principal.2 fun n hn ↦ mem_image_of_mem h (Or.inl hn)
      exact h2.mono_left inf_le_right
  obtain ⟨c, hc, hce⟩ := hhC.2.2 e he
  have hcq : c = q := h.eq_symm_apply.2 hce
  rcases hc with hc | hc
  · exact hc.2 hcq
  · refine hne (hhC.2.1 he) ?_
    rw [← show c = φ m from hc]
    exact hce

/-! ### Compact sets and closed sets -/

private theorem nowhereDense_of_isCompact
    (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x)
    (hd : ∀ V : Set ℤ_[2], IsOpen V → V.Nonempty → ∃ m ∈ V, m ∈ generic ∧ φ m = 0)
    {K : Set (Pt φ)} (hK : IsCompact K) (hne : K ≠ univ) :
    IsNowhereDense ((fun n : ℤ ↦ (n : ℤ_[2])) '' K) := by
  obtain ⟨p, hp⟩ : ∃ p : ℤ, p ∉ (K : Set ℤ) := (ne_univ_iff_exists_notMem K).1 hne
  refine not_nonempty_iff_eq_empty.1 fun hV ↦ ?_
  let g : Dih := ⟨1, p⟩
  have hg : ∀ x : ℤ_[2], g • x = x + ((p : ℤ) : ℤ_[2]) := fun x ↦ by simp [Dih.smul_def, g]
  obtain ⟨m, hmV, hm, hm0⟩ := hd ((fun x : ℤ_[2] ↦ g • x) ⁻¹'
      interior (closure ((fun n : ℤ ↦ (n : ℤ_[2])) '' K)))
    (isOpen_interior.preimage (by simp only [hg]; fun_prop))
    (hV.preimage (MulAction.surjective g))
  have hgm := smul_mem g m hm
  have hpm : φ (g • m) = p := by
    rw [hφ m hm, hm0]
    simp [Dih.smul_def, g]
  let L : Set ℤ := K
  let H : Filter ℤ := comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 (g • m)) ⊓ 𝓟 L
  have hH : H.NeBot := by
    refine inf_principal_neBot_iff.2 fun s ⟨t, ht, hts⟩ ↦ ?_
    obtain ⟨_, hx, n, hn, rfl⟩ := mem_closure_iff_nhds.1 (interior_subset hmV) t ht
    exact ⟨n, hts hx, hn⟩
  obtain ⟨D, hD, hle⟩ := exists_infinite H (inf_le_left.trans (comap_le_cofinite hgm))
  have hN : (cofinite ⊓ 𝓟 D : Filter ℤ).NeBot := hD.cofinite_inf_principal_neBot
  let u : Ultrafilter ℤ := Ultrafilter.of (cofinite ⊓ 𝓟 D)
  have hu : (u : Filter ℤ) ≤ cofinite ⊓ 𝓟 D := Ultrafilter.of_le _
  obtain ⟨x, hxK, hx⟩ := isCompact_iff_ultrafilter_le_nhds.1 hK u
    (hu.trans (hle.trans inf_le_right))
  have hC : IsClosed (X := Pt φ) (D \ {x} ∪ {φ (g • m)}) :=
    isClosed_iff.2 (Or.inr (small_insert hgm
      (tendsto_comap.mono_left (hle.trans inf_le_left)) sdiff_subset))
  have hxC : x ∉ (D \ {x} ∪ {φ (g • m)} : Set ℤ) := by
    rintro (h | h)
    · exact h.2 rfl
    · exact hp (by rw [← hpm, ← show x = φ (g • m) from h]; exact hxK)
  have h1 : (D \ {x} ∪ {φ (g • m)} : Set ℤ)ᶜ ∈ (u : Filter ℤ) :=
    hx (hC.isOpen_compl.mem_nhds hxC)
  have h2 : D ∈ (u : Filter ℤ) := le_principal_iff.1 (hu.trans inf_le_right)
  have h3 : ({(x : ℤ)}ᶜ : Set ℤ) ∈ (u : Filter ℤ) :=
    (hu.trans inf_le_left) (finite_singleton (x : ℤ)).compl_mem_cofinite
  obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := u.nonempty_of_mem (inter_mem (inter_mem h1 h2) h3)
  exact hy1 (Or.inl ⟨hy2, hy3⟩)

private theorem countable_closure {C : Set ℤ} (hC : Small φ C) :
    (closure ((fun n : ℤ ↦ (n : ℤ_[2])) '' C)).Countable := by
  refine ((C.to_countable.image fun n : ℤ ↦ (n : ℤ_[2])).union hC.1.countable).mono fun x hx ↦ ?_
  by_contra hxC
  rw [mem_union, not_or] at hxC
  have h1 : (comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 x) ⊓ 𝓟 C).NeBot := by
    refine inf_principal_neBot_iff.2 fun s ⟨t, ht, hts⟩ ↦ ?_
    obtain ⟨_, hy, n, hn, rfl⟩ := mem_closure_iff_nhds.1 hx t ht
    exact ⟨n, hts hy, hn⟩
  refine hxC.2 ?_
  have h2 : comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 x) ⊓ 𝓟 C ≤ cofinite ⊓ 𝓟 C := by
    refine le_inf (fun s hs ↦ ?_) inf_le_right
    rw [mem_inf_principal]
    refine ⟨((fun n : ℤ ↦ (n : ℤ_[2])) '' (sᶜ ∩ C))ᶜ,
      ((Finite.image _ (Finite.inter_of_left hs C)).isClosed.isOpen_compl).mem_nhds ?_,
      fun n hn hnC ↦ ?_⟩
    · rintro ⟨n, hn, hnx⟩
      exact hxC.1 ⟨n, hn.2, hnx⟩
    · by_contra hns
      exact hn ⟨n, ⟨hns, hnC⟩, rfl⟩
  have h3 : Tendsto (fun n : ℤ ↦ (n : ℤ_[2]))
      (comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 x) ⊓ 𝓟 C) (𝓝 x) := tendsto_comap.mono_left inf_le_left
  exact ClusterPt.mono h3.mapClusterPt (map_mono h2)

/-- By Baire's theorem few translations of a nowhere dense set meet a set with countable
closure. -/
private theorem nowhereDense_translations {K C : Set ℤ}
    (hK : IsNowhereDense ((fun n : ℤ ↦ (n : ℤ_[2])) '' K))
    (hC : (closure ((fun n : ℤ ↦ (n : ℤ_[2])) '' C)).Countable) :
    IsNowhereDense ((fun n : ℤ ↦ (n : ℤ_[2])) '' {n | ∃ k ∈ K, n + k ∈ C}) := by
  let A := closure ((fun n : ℤ ↦ (n : ℤ_[2])) '' C)
  let B := closure ((fun n : ℤ ↦ (n : ℤ_[2])) '' K)
  have hAB : IsClosed (A - B) := by
    have h := ((isClosed_closure (s := (fun n : ℤ ↦ (n : ℤ_[2])) '' C)).isCompact.prod
      (isClosed_closure (s := (fun n : ℤ ↦ (n : ℤ_[2])) '' K)).isCompact).image
      (f := fun x : ℤ_[2] × ℤ_[2] ↦ x.1 - x.2) (by fun_prop)
    rw [sub_image_prod] at h
    exact h.isClosed
  have h1 : (fun n : ℤ ↦ (n : ℤ_[2])) '' {n | ∃ k ∈ K, n + k ∈ C} ⊆ A - B := by
    rintro _ ⟨n, ⟨k, hk, hnk⟩, rfl⟩
    exact ⟨_, subset_closure ⟨_, hnk, rfl⟩, _, subset_closure ⟨k, hk, rfl⟩, by simp⟩
  refine IsNowhereDense.mono h1 ?_
  rw [IsNowhereDense, hAB.closure_eq]
  refine not_nonempty_iff_eq_empty.1 fun hne ↦ not_isMeagre_of_isOpen isOpen_interior hne ?_
  refine IsMeagre.mono (interior_subset.trans ?_) (isMeagre_biUnion hC
    (f := fun a ↦ (Homeomorph.subLeft a) '' B) fun a _ ↦ IsNowhereDense.isMeagre ?_)
  rotate_left
  · rw [IsNowhereDense, ← Homeomorph.image_closure, ← Homeomorph.image_interior,
      hK.closure, image_empty]
  · rintro _ ⟨a, ha, b, hb, rfl⟩
    exact mem_biUnion ha ⟨b, hb, rfl⟩

/-! ### The compact-open topology -/

/-- The filter of the sets of integers with nowhere dense complement. -/
private def large : Filter ℤ :=
  comk (fun s ↦ IsNowhereDense ((fun n : ℤ ↦ (n : ℤ_[2])) '' s)) (by simp)
    (fun _ ht _ hst ↦ IsNowhereDense.mono (image_mono hst) ht)
    (fun _ hs _ ht ↦ by rw [image_union]; exact hs.union ht)

private instance : large.NeBot := ⟨fun h ↦ by
  have h1 : (∅ : Set ℤ) ∈ large := h ▸ mem_bot
  have h2 : IsNowhereDense ((fun n : ℤ ↦ (n : ℤ_[2])) '' (∅ : Set ℤ)ᶜ) := h1
  rw [compl_empty, image_univ, IsNowhereDense, (PadicInt.denseRange_intCast).closure_range,
    interior_univ] at h2
  exact empty_ne_univ h2.symm⟩

private theorem not_group
    (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x)
    (hd : ∀ V : Set ℤ_[2], IsOpen V → V.Nonempty → ∃ m ∈ V, m ∈ generic ∧ φ m = 0) :
    ¬ CompactOpenHomeoGroup (Pt φ) := fun hG ↦ by
  let : TopologicalSpace (Pt φ ≃ₜ Pt φ) := compactOpenHomeoTopology (Pt φ)
  let τ : ℤ → (Pt φ ≃ₜ Pt φ) := fun n ↦ act hφ ⟨1, n⟩
  have hτ : ∀ n k : ℤ, (τ n k : ℤ) = n + k := fun n k ↦ by
    change (⟨1, n⟩ : Dih) • k = n + k
    simp [Dih.smul_def, add_comm]
  have key : ∀ g : Pt φ ≃ₜ Pt φ, Tendsto τ large (𝓝 g) := fun g ↦ by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    by_cases h1 : K = univ
    · have h2 : U = univ := by
        rw [h1, mapsTo_univ_iff] at hKU
        exact eq_univ_of_forall fun x ↦ by simpa using hKU (g.symm x)
      exact Eventually.of_forall fun n ↦ h2 ▸ mapsTo_univ _ _
    · rcases isClosed_iff.1 hU.isClosed_compl with h2 | h2
      · have h3 : K = ∅ := eq_empty_iff_forall_notMem.2 fun x hx ↦
          (h2 ▸ mem_univ (g x) : g x ∈ Uᶜ) (hKU hx)
        exact Eventually.of_forall fun n ↦ h3 ▸ mapsTo_empty _ _
      · have h3 := nowhereDense_translations (nowhereDense_of_isCompact hφ hd hK h1)
          (countable_closure h2)
        refine h3.mono (image_mono fun n hn ↦ ?_)
        have hn' : ¬ MapsTo (τ n) K U := hn
        simp only [MapsTo, not_forall] at hn'
        obtain ⟨k, hk, hkU⟩ := hn'
        exact ⟨k, hk, fun h ↦ hkU (hτ n k ▸ h)⟩
  have h1 : Tendsto (fun n ↦ (τ n).trans (τ n).symm) large
      (𝓝 ((Homeomorph.refl (Pt φ)).trans (τ 1).symm)) :=
    (hG.continuous_comp.tendsto (Homeomorph.refl (Pt φ), (τ 1).symm)).comp
      ((key _).prodMk_nhds ((hG.continuous_symm.tendsto (τ 1)).comp (key (τ 1))))
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at h1
  let z : Pt φ := (0 : ℤ)
  obtain ⟨n, hn⟩ := (h1 {z} isCompact_singleton {z}ᶜ isOpen_compl_singleton (by
    rintro _ rfl h
    have h2 : (τ 1).symm z = z := h
    have h3 : (1 + 0 : ℤ) = 0 := (hτ 1 0).symm.trans ((τ 1).symm_apply_eq.1 h2).symm
    omega)).exists
  exact hn rfl ((τ n).symm_apply_apply z)

private theorem bihomogeneous (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x) :
    BihomogeneousSpace (Pt φ) := by
  refine ⟨fun x y ↦ ?_⟩
  let a : ℤ := x
  let b : ℤ := y
  refine ⟨act hφ ⟨-1, a + b⟩, ?_, ?_⟩
  · change (⟨-1, a + b⟩ : Dih) • a = b
    simp [Dih.smul_def]
  · change (⟨-1, a + b⟩ : Dih) • b = a
    simp [Dih.smul_def]

private theorem act_translation (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x) (k : ℤ) :
    (act hφ ⟨1, 1⟩ : Pt φ → Pt φ) k = k + 1 := by
  change (⟨1, 1⟩ : Dih) • k = k + 1
  simp [Dih.smul_def]

private theorem not_torsion (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x) :
    ¬TorsionHomeomorphismGroup (Pt φ) := fun hT ↦ by
  obtain ⟨n, hn, h⟩ := hT.out (act hφ ⟨1, 1⟩)
  let z : Pt φ := (0 : ℤ)
  have h1 : ∀ k : ℕ, (act hφ ⟨1, 1⟩ : Pt φ → Pt φ)^[k] z = (k : ℤ) := fun k ↦ by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih]
      exact (act_translation hφ k).trans (Nat.cast_succ (R := ℤ) k).symm
  have h2 := h1 n
  rw [h] at h2
  have h3 : (0 : ℤ) = n := h2
  omega

private theorem not_hfpp (hφ : ∀ x ∈ generic, ∀ g : Dih, φ (g • x) = g • φ x) :
    ¬HomeomorphismFixedPointProperty (Pt φ) := fun hF ↦ by
  obtain ⟨x, hx⟩ := hF.out (act hφ ⟨1, 1⟩)
  let k : ℤ := x
  have h1 : k + 1 = k := (act_translation hφ k).symm.trans hx
  omega

private theorem not_stronglyTwo
    (hh : ∀ h : Equiv.Perm ℤ, (∀ g : Dih, ∃ p : ℤ, h p ≠ g • p) →
      ∃ m ∈ generic, ∃ e, Moves h m e ∧ (e ∈ generic → h (φ m) ≠ φ e)) :
    ¬StronglyTwoHomogeneousSpace (Pt φ) := fun hS ↦ by
  obtain ⟨h, h0, h1⟩ := hS.out (0 : ℤ) (1 : ℤ) (0 : ℤ) (2 : ℤ)
    (zero_ne_one (α := ℤ)) (two_ne_zero (α := ℤ)).symm
  obtain ⟨g, hg⟩ := exists_act hh h
  have h2 : g • (0 : ℤ) = 0 := (hg 0).symm.trans h0
  have h3 : g • (1 : ℤ) = 2 := (hg 1).symm.trans h1
  rw [Dih.smul_def] at h2 h3
  rcases Int.units_eq_one_or g.sgn with h4 | h4 <;> simp [h4] at h2 h3 <;> omega

/-- The set of all integers accumulates at every point, so it is not the union of two small
closed sets. -/
private theorem preirreducible
    (hd : ∀ V : Set ℤ_[2], IsOpen V → V.Nonempty → ∃ m ∈ V, m ∈ generic ∧ φ m = 0) :
    PreirreducibleSpace (Pt φ) where
  isPreirreducible_univ U V hU hV := by
    rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
    by_contra hn
    have key {W : Set (Pt φ)} (hW : IsOpen W) {w : Pt φ} (hw : w ∈ W) : (lim Wᶜ).Finite := by
      rcases isClosed_iff.1 hW.isClosed_compl with h | h
      · exact (h ▸ mem_univ w : w ∈ Wᶜ).elim hw
      · exact h.1
    have h1 : (lim (univ : Set ℤ)).Finite := by
      let A : Set ℤ := Uᶜ
      let B : Set ℤ := Vᶜ
      have h2 : (univ : Set ℤ) = A ∪ B := by
        refine (eq_univ_of_forall fun z ↦ ?_).symm
        by_contra hz
        exact hn ⟨z, trivial, not_not.1 fun h ↦ hz (.inl h), not_not.1 fun h ↦ hz (.inr h)⟩
      rw [h2, lim_union]
      exact (key hU hx).union (key hV hy)
    have h3 : generic ⊆ lim (univ : Set ℤ) := fun m hm ↦ by
      have h4 : (comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 m)).NeBot :=
        comap_neBot fun s hs ↦ by
          obtain ⟨_, hxs, n, rfl⟩ := mem_closure_iff_nhds.1 (PadicInt.denseRange_intCast m) s hs
          exact ⟨n, hxs⟩
      have h5 : Tendsto (fun n : ℤ ↦ (n : ℤ_[2])) (comap (fun n : ℤ ↦ (n : ℤ_[2])) (𝓝 m)) (𝓝 m) :=
        tendsto_comap
      exact ClusterPt.mono h5.mapClusterPt (map_mono (le_inf (comap_le_cofinite hm) (by simp)))
    have h6 : (generic : Set ℤ_[2]).Finite := h1.subset h3
    obtain ⟨m, hm, hm', -⟩ := hd genericᶜ h6.isClosed.isOpen_compl
      ⟨0, fun h ↦ h 0 (by simp)⟩
    exact hm hm'

/-- The code that defines the space. -/
private noncomputable def code : ℤ_[2] → ℤ := exists_code.choose

private theorem code_spec : (∀ x ∈ generic, ∀ g : Dih, code (g • x) = g • code x) ∧
    (∀ V : Set ℤ_[2], IsOpen V → V.Nonempty → ∃ m ∈ V, m ∈ generic ∧ code m = 0) ∧
    ∀ h : Equiv.Perm ℤ, (∀ g : Dih, ∃ p : ℤ, h p ≠ g • p) →
      ∃ m ∈ generic, ∃ e, Moves h m e ∧ (e ∈ generic → h (code m) ≠ code e) :=
  exists_code.choose_spec

end DihedralSpace

/-- The integers with the topology in which a proper subset is closed if its accumulation points in
the `2`-adic integers form a finite set of generic points whose codes belong to the subset. -/
@[expose] public def DihedralIntegers : Type := ℤ

namespace DihedralIntegers

open DihedralSpace

/-- The topology given by the code. -/
@[no_expose] public instance : TopologicalSpace DihedralIntegers :=
  inferInstanceAs (TopologicalSpace (Pt code))

/-- The underlying set is the set of integers. -/
@[expose] public def equivInt : DihedralIntegers ≃ ℤ := Equiv.refl ℤ

/-- The space has two points. -/
public instance nontrivial : Nontrivial DihedralIntegers := equivInt.nontrivial

/-- Points are closed. -/
public instance t1Space : T1Space DihedralIntegers := inferInstanceAs (T1Space (Pt code))

/-- Every ultrafilter converges, to the code of a limit in the `2`-adic integers. -/
public instance compactSpace : CompactSpace DihedralIntegers :=
  inferInstanceAs (CompactSpace (Pt code))

/-- Any two nonempty open sets meet. -/
public instance preirreducibleSpace : PreirreducibleSpace DihedralIntegers :=
  preirreducible code_spec.2.1

/-- Every homeomorphism has the form `x ↦ x + k` or `x ↦ -x + k`. -/
public theorem exists_eq (h : DihedralIntegers ≃ₜ DihedralIntegers) :
    ∃ k : ℤ, (∀ x, equivInt (h x) = equivInt x + k) ∨ ∀ x, equivInt (h x) = -equivInt x + k := by
  obtain ⟨g, hg⟩ := exists_act code_spec.2.2 h
  refine ⟨g.shift, ?_⟩
  rcases Int.units_eq_one_or g.sgn with h1 | h1
  · refine .inl fun x ↦ (hg x).trans ?_
    change g • equivInt x = equivInt x + g.shift
    simp [Dih.smul_def, h1]
  · refine .inr fun x ↦ (hg x).trans ?_
    change g • equivInt x = -equivInt x + g.shift
    simp [Dih.smul_def, h1]

/-- The homeomorphisms are determined by a sign and an integer. -/
public instance countableHomeomorphismGroup : CountableHomeomorphismGroup DihedralIntegers := by
  refine ⟨?_⟩
  choose f hf using exists_act (φ := code) code_spec.2.2
  exact Function.Injective.countable (f := f) fun a b hab ↦ Homeomorph.ext fun x ↦
    (hf a x).trans ((congrArg (fun g : Dih ↦ g • (show ℤ from x)) hab).trans (hf b x).symm)

/-- The map `x ↦ a + b - x` exchanges `a` and `b`. -/
public instance bihomogeneousSpace : BihomogeneousSpace DihedralIntegers :=
  bihomogeneous code_spec.1

/-- Translations have infinite order. -/
public theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup DihedralIntegers :=
  not_torsion code_spec.1

/-- The translation by `1` has no fixed points. -/
public theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty DihedralIntegers := not_hfpp code_spec.1

/-- No homeomorphism fixes `0` and maps `1` to `2`. -/
public theorem not_stronglyTwoHomogeneousSpace : ¬StronglyTwoHomogeneousSpace DihedralIntegers :=
  not_stronglyTwo code_spec.2.2

/-- Translations converge to every homeomorphism in the compact-open topology. -/
public theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup DihedralIntegers :=
  not_group code_spec.1 code_spec.2.1

end DihedralIntegers

end TopologyByExample
