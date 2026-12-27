/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
import Mathlib.Topology.Algebra.Group.GroupTopology
import TopologyByExample.OpenProblems.Resolved.FreeResiduallyFinite
import TopologyByExample.OpenProblems.Resolved.TopologyPentagon
import TopologyByExample.OpenProblems.Resolved.Wreath

/-!
# Group topologies on free groups and on free abelian groups

The posets of Hausdorff group topologies on a free group with at least two generators and on a free
abelian group are not isomorphic. By the modular law, the poset of an abelian group has no
pentagon. A pentagon for the free group is lifted from the wreath product of the alternating group
of degree five and the integers. Let `X ⊆ V` be the subgroups of orders `2` and `4` of the
alternating group of degree four, and let `Y` be a subgroup of order `3`. The three topologies are
given by the sequences with finite support and with values in `X`, `V` and `Y`, together with a
family of normal subgroups. All nontrivial elements of `V` are conjugate under `Y`, so small
sequences in `V` are products of small sequences in `X` and `Y`.

This proves TBE-OP-2392, Question 3I.2 of Shakhmatov in Comfort's chapter of *Open Problems in
Topology*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.WreathPentagon

open TopologyPentagon Wreath Opit1GeneralContinuaAlgCp

section Lift

variable {S F : Type} [Group S] [Group F] {π : F →* W S}

/-- The basic neighbourhoods of `1`: a large normal subgroup is cut down to the elements whose
image is a small function with values in `Z`. -/
private def nbhd (π : F →* W S) (Z : Subgroup S) (i : ℕ × {K : Subgroup F // Large π K}) :
    Subgroup F :=
  ((tail i.1 Z).map inl).comap π ⊓ i.2.val

private theorem nbhd_mono {Z : Subgroup S} {i j : ℕ × {K : Subgroup F // Large π K}}
    (h1 : j.1 ≤ i.1) (h2 : i.2.val ≤ j.2.val) : nbhd π Z i ≤ nbhd π Z j := by
  rintro g ⟨⟨d, hd, hdg⟩, hg⟩
  exact ⟨⟨d, ⟨hd.1, fun n ↦ ⟨(hd.2 n).1, fun hn ↦ (hd.2 n).2 (hn.trans_le h1)⟩⟩, hdg⟩, h2 hg⟩

variable [Group.IsPerfect S]

private theorem exists_nbhd_le (i j : ℕ × {K : Subgroup F // Large π K}) :
    ∃ k, ∀ Z, nbhd π Z k ≤ nbhd π Z i ⊓ nbhd π Z j :=
  ⟨⟨max i.1 j.1, _, i.2.property.inf j.2.property⟩, fun _ ↦ le_inf (nbhd_mono (le_max_left _ _)
    inf_le_left)
    (nbhd_mono (le_max_right _ _) inf_le_right)⟩

omit [Group.IsPerfect S] in
private theorem exists_nbhd_conj (hπ : ∀ g, Tame (π g)) (Z : Subgroup S)
    (i : ℕ × {K : Subgroup F // Large π K}) (g : F) :
    ∃ j, ∀ x ∈ nbhd π Z j, g * x * g⁻¹ ∈ nbhd π Z i := by
  obtain ⟨m, hm⟩ := hπ g i.1
  refine ⟨(m, i.2), ?_⟩
  rintro x ⟨⟨d, hd, hdx⟩, hx⟩
  obtain ⟨e, he, hde⟩ := hm Z d hd
  refine ⟨⟨e, he, ?_⟩, i.2.property.1.conj_mem x hx g⟩
  rw [map_mul, map_mul, map_inv, ← hdx, ← hde]

/-- A pentagon of group topologies. -/
private theorem pentagon (hπ : ∀ g, Tame (π g)) (htop : Large π ⊤)
    (hsep : ∀ g : F, g ≠ 1 → ∃ K, Large π K ∧ g ∉ K) {X V Y : Subgroup S} (hXV : X < V)
    (hVY : V ⊓ Y = ⊥)
    (hconj : ∀ v ∈ V, ∃ h ∈ Y, ∃ x ∈ X, h * x * h⁻¹ = v) : Pentagon (HausdorffGroupTopology F) := by
  classical
  have : Nonempty (ℕ × {K : Subgroup F // Large π K}) := ⟨0, _, htop⟩
  choose τ hτ hτU using fun Z ↦ exists_topology_of_subgroups (nbhd π Z)
    (fun i j ↦ (exists_nbhd_le i j).imp fun k hk ↦ hk Z) (exists_nbhd_conj hπ Z)
  -- the topology of the large normal subgroups
  have hne : Nonempty {K : Subgroup F // Large π K} := ⟨_, htop⟩
  obtain ⟨κ, hκ, hκU⟩ := exists_topology_of_subgroups
    (fun K : {K : Subgroup F // Large π K} ↦ K.val) (fun K K' ↦ ⟨⟨_,
      K.property.inf K'.property⟩, le_rfl⟩)
    (fun K g ↦ ⟨K, fun x hx ↦ K.property.1.conj_mem x hx g⟩)
  have hκT : @T2Space F κ := @IsTopologicalGroup.t2Space_of_one_sep F κ _ hκ fun g hg ↦ by
    obtain ⟨K, hK, hgK⟩ := hsep g hg
    exact ⟨K, (hκU _).2 ⟨⟨K, hK⟩, Subset.rfl⟩, hgK⟩
  have hτκ (Z) : τ Z ≤ κ := le_of_nhds_one (hτ Z) hκ fun U hU ↦ by
    obtain ⟨K, hK⟩ := (hκU U).1 hU
    exact (hτU Z U).2 ⟨(0, K), fun x hx ↦ hK hx.2⟩
  have hτXV : τ X ≤ τ V := le_of_nhds_one (hτ X) (hτ V) fun U hU ↦ by
    obtain ⟨i, hi⟩ := (hτU V U).1 hU
    refine (hτU X U).2 ⟨i, fun x hx ↦ hi ?_⟩
    obtain ⟨⟨d, hd, hdx⟩, hx⟩ := hx
    exact ⟨⟨d, ⟨hd.1, fun n ↦ ⟨hXV.le (hd.2 n).1, (hd.2 n).2⟩⟩, hdx⟩, hx⟩
  -- the infimum
  have hinf : τ V ⊓ τ Y ≤ τ X :=
    le_of_nhds_one (isTopologicalGroup_inf (hτ V) (hτ Y)) (hτ X) fun U hU ↦ by
      obtain ⟨i, hi⟩ := (hτU X U).1 hU
      rw [@nhds_inf F (τ V) (τ Y) 1]
      refine Filter.mem_inf_iff_superset.2 ⟨_, (hτU V _).2 ⟨i, Subset.rfl⟩, _,
        (hτU Y _).2 ⟨i, Subset.rfl⟩, ?_⟩
      rintro x ⟨⟨⟨d, hd, hdx⟩, hx⟩, ⟨⟨e, he, hex⟩, -⟩⟩
      refine hi ⟨⟨d, ⟨hd.1, fun n ↦ ⟨?_, (hd.2 n).2⟩⟩, hdx⟩, hx⟩
      have hde : d = e := SemidirectProduct.inl_injective (hdx.trans hex.symm)
      have : d n ∈ V ⊓ Y := ⟨(hd.2 n).1, hde ▸ (he.2 n).1⟩
      rw [hVY, Subgroup.mem_bot] at this
      exact this ▸ one_mem _
  -- the supremum
  let σ : GroupTopology F := ⟨τ X, hτ X⟩ ⊔ ⟨τ Y, hτ Y⟩
  have hσX : τ X ≤ σ.toTopologicalSpace :=
    GroupTopology.toTopologicalSpace_le.2 (le_sup_left (a := (⟨τ X, hτ X⟩ : GroupTopology F)))
  have hσY : τ Y ≤ σ.toTopologicalSpace :=
    GroupTopology.toTopologicalSpace_le.2 (le_sup_right (b := (⟨τ Y, hτ Y⟩ : GroupTopology F)))
  have hσ (ρ : TopologicalSpace F) (hρ : @IsTopologicalGroup F ρ _) (h1 : τ X ≤ ρ) (h2 : τ Y ≤ ρ) :
      σ.toTopologicalSpace ≤ ρ :=
    GroupTopology.toTopologicalSpace_le.2 (sup_le (c := (⟨ρ, hρ⟩ : GroupTopology F)) h1 h2)
  have hσG := σ.toIsTopologicalGroup
  have hVσ : τ V ≤ σ.toTopologicalSpace := le_of_nhds_one (hτ V) hσG fun U hU ↦ by
    obtain ⟨O, hO, -, hOU⟩ := exists_sq hσG hU
    obtain ⟨O', hO', hOi, hOO⟩ := exists_sq hσG hO
    obtain ⟨i, hi⟩ := (hτU X _).1 (nhds_one_le hσX hO')
    obtain ⟨j, hj⟩ := (hτU Y _).1 (nhds_one_le hσY hO')
    obtain ⟨k, hk⟩ := exists_nbhd_le i j
    refine (hτU V U).2 ⟨k, ?_⟩
    rintro g ⟨⟨d, hd, hdg⟩, hg⟩
    have h1 (n : ℤ) : ∃ h ∈ Y, ∃ x ∈ X, h * x * h⁻¹ = d n ∧ (d n = 1 → h = 1 ∧ x = 1) := by
      by_cases hn : d n = 1
      · exact ⟨1, one_mem _, 1, one_mem _, by simp [hn], fun _ ↦ ⟨rfl, rfl⟩⟩
      · obtain ⟨h, hh, x, hx, h1⟩ := hconj _ (hd.2 n).1
        exact ⟨h, hh, x, hx, h1, fun h ↦ absurd h hn⟩
    choose q hq u hu hqu h1 using h1
    have hq' : q ∈ tail k.1 Y := ⟨hd.1.subset fun n hn hdn ↦ hn (h1 n hdn).1,
      fun n ↦ ⟨hq n, fun hn ↦ (h1 n ((hd.2 n).2 hn)).1⟩⟩
    have hu' : u ∈ tail k.1 X := ⟨hd.1.subset fun n hn hdn ↦ hn (h1 n hdn).2,
      fun n ↦ ⟨hu n, fun hn ↦ (h1 n ((hd.2 n).2 hn)).2⟩⟩
    obtain ⟨a, haK, ha⟩ := k.2.property.2 q hq'.1
    obtain ⟨b, hbK, hb⟩ := k.2.property.2 u hu'.1
    have ha' : a ∈ O' := hj (hk Y ⟨⟨q, hq', ha.symm⟩, haK⟩).2
    have hb' : b ∈ O' := hi (hk X ⟨⟨u, hu', hb.symm⟩, hbK⟩).1
    have hr : (a * b * a⁻¹)⁻¹ * g ∈ O' := by
      refine hi (hk X ⟨⟨1, one_mem _, ?_⟩, ?_⟩).1
      · rw [map_one, map_mul, map_inv, map_mul, map_mul, map_inv, ha, hb, ← hdg, ← map_inv (inl
        (S := S)),
          ← map_mul, ← map_mul, show q * u * q⁻¹ = d from funext hqu, inv_mul_cancel]
      · change _ ∈ k.2.val
        exact mul_mem (inv_mem (mul_mem (mul_mem haK hbK) (inv_mem haK))) hg
    have ha'' : a⁻¹ ∈ O' := by rwa [← hOi, Set.inv_mem_inv]
    have h2 := hOU (mul_mem_mul (hOO (mul_mem_mul ha' hb')) (hOO (mul_mem_mul ha'' hr)))
    rwa [← mul_assoc, mul_inv_cancel_left] at h2
  let P (Z) : HausdorffGroupTopology F := ⟨τ Z, hτ Z, t2Space_antitone (hτκ Z) hκT⟩
  let s : HausdorffGroupTopology F :=
    ⟨σ.toTopologicalSpace, hσG, t2Space_antitone (hσ κ hκ (hτκ X) (hτκ Y)) hκT⟩
  let m : HausdorffGroupTopology F := ⟨τ X ⊓ τ Y, isTopologicalGroup_inf (hτ X) (hτ Y),
    t2Space_antitone (inf_le_left.trans (hτκ X)) hκT⟩
  have k1 : P X ≤ P V := hτXV
  have k2 : P X ≤ s := hσX
  have k3 : P Y ≤ s := hσY
  have k4 : P V ≤ s := hVσ
  have k5 : m ≤ P X := inf_le_left (a := τ X)
  have k6 : m ≤ P Y := inf_le_right (a := τ X)
  refine ⟨P X, P V, P Y, s, m, ⟨k1, fun h ↦ ?_⟩, ⟨?_, fun r hr ↦ ?_⟩, ⟨?_, fun r hr ↦ ?_⟩,
    ⟨?_, fun r hr ↦ ?_⟩, ⟨?_, fun r hr ↦ ?_⟩⟩
  · obtain ⟨v, hvV, hvX⟩ := exists_mem_notMem_of_lt hXV
    obtain ⟨i, hi⟩ := (hτU V _).1 (nhds_one_le (t := τ V) (t' := τ X) h
      ((hτU X _).2 ⟨(0, ⟨_, htop⟩), Subset.rfl⟩))
    obtain ⟨g, hgK, hg⟩ := i.2.property.2 _ (finite_single i.1 v)
    have h3 : single i.1 v ∈ tail i.1 V := by
      refine ⟨finite_single _ v, fun n ↦ ?_⟩
      by_cases hn : n = i.1
      · subst hn
        exact ⟨by rwa [single_same], fun h ↦ by simp at h⟩
      · rw [single_of_ne hn]
        exact ⟨one_mem _, fun _ ↦ rfl⟩
    obtain ⟨⟨d, hd, hdg⟩, -⟩ := hi ⟨⟨single i.1 v, h3, hg.symm⟩, hgK⟩
    have h1 : d = single i.1 v := SemidirectProduct.inl_injective (hdg.trans hg)
    have h2 := (hd.2 i.1).1
    rw [h1, single_same] at h2
    exact hvX h2
  · rintro _ (rfl | rfl)
    exacts [k2, k3]
  · exact hσ r.val r.property.1 (hr (by simp : P X ∈ _)) (hr (by simp : P Y ∈ _))
  · rintro _ (rfl | rfl)
    exacts [k4, k3]
  · exact hσ r.val r.property.1 (k1.trans (hr (by simp : P V ∈ _))) (hr (by simp : P Y ∈ _))
  · rintro _ (rfl | rfl)
    exacts [k5, k6]
  · have k7 : r.val ≤ τ X := hr (by simp : P X ∈ _)
    have k8 : r.val ≤ τ Y := hr (by simp : P Y ∈ _)
    exact le_inf k7 k8
  · rintro _ (rfl | rfl)
    exacts [k5.trans k1, k6]
  · have k7 : r.val ≤ τ V := hr (by simp : P V ∈ _)
    have k8 : r.val ≤ τ Y := hr (by simp : P Y ∈ _)
    exact le_inf ((le_inf k7 k8).trans hinf) k8

end Lift

/-! ### The alternating group of degree five -/

private abbrev S := alternatingGroup (Fin 5)

private instance : Group.IsPerfect S := ⟨commutator_alternatingGroup_eq_top (by simp)⟩

open Equiv in
/-- The double transposition `(0 1)(2 3)`. -/
private def x₁ : S := ⟨swap 0 1 * swap 2 3,
  Perm.mem_alternatingGroup.2 (by decide)⟩

open Equiv in
/-- The double transposition `(0 2)(1 3)`. -/
private def x₂ : S := ⟨swap 0 2 * swap 1 3,
  Perm.mem_alternatingGroup.2 (by decide)⟩

open Equiv in
/-- The double transposition `(0 3)(1 2)`. -/
private def x₃ : S := ⟨swap 0 3 * swap 1 2,
  Perm.mem_alternatingGroup.2 (by decide)⟩

open Equiv in
/-- A cycle of length three. -/
private def y₁ : S := ⟨swap 0 1 * swap 1 2,
  Perm.mem_alternatingGroup.2 (by decide)⟩

/-- The subgroup of order two. -/
private def subX : Subgroup S where
  carrier := {1, x₁}
  one_mem' := by simp
  mul_mem' := by rintro _ _ (rfl | rfl) (rfl | rfl) <;> decide
  inv_mem' := by rintro _ (rfl | rfl) <;> decide

/-- The subgroup of order four. -/
private def subV : Subgroup S where
  carrier := {1, x₁, x₂, x₃}
  one_mem' := by simp
  mul_mem' := by rintro _ _ (rfl | rfl | rfl | rfl) (rfl | rfl | rfl | rfl) <;> decide
  inv_mem' := by rintro _ (rfl | rfl | rfl | rfl) <;> decide

/-- The subgroup of order three. -/
private def subY : Subgroup S where
  carrier := {1, y₁, y₁⁻¹}
  one_mem' := by simp
  mul_mem' := by rintro _ _ (rfl | rfl | rfl) (rfl | rfl | rfl) <;> decide
  inv_mem' := by rintro _ (rfl | rfl | rfl) <;> decide

private theorem subX_lt : subX < subV := by
  refine lt_iff_le_and_exists_mem_notMem.2 ⟨?_, x₂, ?_, ?_⟩
  · rintro _ (rfl | rfl)
    exacts [.inl rfl, .inr (.inl rfl)]
  · exact .inr (.inr (.inl rfl))
  · rintro (h | h)
    · exact absurd h (by decide)
    · exact absurd h (by decide)

private theorem subV_inf : subV ⊓ subY = ⊥ := by
  refine (Subgroup.eq_bot_iff_forall _).2 ?_
  rintro _ ⟨rfl | rfl | rfl | rfl, h⟩
  · rfl
  all_goals
    rcases h with h | h | h <;> exact absurd h (by decide)

private theorem subV_conj : ∀ v ∈ subV, ∃ h ∈ subY, ∃ x ∈ subX, h * x * h⁻¹ = v := by
  rintro _ (rfl | rfl | rfl | rfl)
  · exact ⟨1, .inl rfl, 1, .inl rfl, by decide⟩
  · exact ⟨1, .inl rfl, x₁, .inr rfl, by decide⟩
  · exact ⟨y₁⁻¹, .inr (.inr rfl), x₁, .inr rfl, by decide⟩
  · exact ⟨y₁, .inr (.inl rfl), x₁, .inr rfl, by decide⟩

/-- The poset of the Hausdorff group topologies on a free group with at least two generators has a
pentagon. -/
private theorem pentagon_free {I F : Type} [Group F] {ι : I → F} [Nontrivial I]
    (h : IsFreeGroupOn I F ι) : Pentagon (HausdorffGroupTopology F) := by
  classical
  obtain ⟨φ, hφ, -⟩ := h (FreeGroup I) FreeGroup.of
  have hφι : (FreeGroup.lift ι).comp φ = MonoidHom.id F :=
    (h F ι).unique (fun i ↦ by simp [hφ]) fun _ ↦ rfl
  have hinj : Injective φ := fun a b hab ↦ by
    have := congrArg (FreeGroup.lift ι) hab
    rwa [← MonoidHom.comp_apply, ← MonoidHom.comp_apply, hφι] at this
  obtain ⟨i₀, i₁, hi⟩ := exists_pair_ne I
  let w (i : I) : W S := if i = i₀ then t 1 else if i = i₁ then inl (gen S) else 1
  let π : F →* W S := (FreeGroup.lift w).comp φ
  have h0 : π (ι i₀) = t 1 := by simp [π, w, hφ]
  have h1 : π (ι i₁) = inl (gen S) := by simp [π, w, hφ, hi.symm]
  have hπ (g : F) : Tame (π g) := by
    refine tame_of_mem finite_gen ?_
    have h2 : (FreeGroup.lift w).range ≤ Subgroup.closure {t 1, inl (gen S)} := by
      refine FreeGroup.range_lift_le ?_
      rintro _ ⟨i, rfl⟩
      simp only [w]
      split_ifs
      · exact Subgroup.subset_closure (by simp)
      · exact Subgroup.subset_closure (by simp)
      · exact one_mem _
    exact h2 ⟨φ g, rfl⟩
  have htop : Large π ⊤ := ⟨inferInstance, fun d hd ↦ by
    obtain ⟨g, hg⟩ := inl_mem_of_gen (Q := π.range) ⟨_, h0⟩ ⟨_, h1⟩ hd
    exact ⟨g, Subgroup.mem_top g, hg⟩⟩
  refine pentagon hπ htop (fun g hg ↦ ?_) subX_lt subV_inf subV_conj
  obtain ⟨n, ψ, hψ⟩ := FreeResiduallyFinite.exists_perm_ne_one (φ g) fun h ↦
    hg (hinj (h.trans (map_one φ).symm))
  exact ⟨(ψ.comp φ).ker, Large.ker h0 htop _, hψ⟩

/-- TBE-OP-2392: the posets of the Hausdorff group topologies on a free group and on a free abelian
group with the same set of at least two generators are not isomorphic. -/
public theorem op2392 : ShakhmatovFreeGroupVsFreeAbelianTopologyPoset := by
  rintro I F FA _ _ ι₁ ι₂ _ h1 - ⟨e, he⟩
  let e' : HausdorffGroupTopology F ≃o HausdorffGroupTopology FA :=
    { toEquiv := e
      map_rel_iff' := fun {a b} ↦ (he a b).symm }
  exact not_pentagon FA ((pentagon_free h1).map e')

end TopologyByExample.OpenProblems.Resolved.WreathPentagon
