/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.AlphaModels.ThinSets
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.MeasuredQSet.Codes
import all TopologyByExample.Forcing.CreatureQSet.Generic

/-!
# The branch of a tree of creatures avoids thin sets

A tree of creatures loses at most one unit of the exponent if one label is removed at each node. So
the sequence of labels given by a generic filter is almost disjoint from each set of the first model
which contains at most one label at each place.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : Params M} {T Y : ZFSet.{u}}

/-- There is at most one label at each place. -/
private theorem isLabel_unique {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ZFSet.{u}}
    {i i' : ZFSet.{u}} (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hv : D.Valid V)
    (hG : IsGeneric (D.poset hMV hT hY) G) {n : ℕ} (h : Params.IsLabel G (zfNat n) i)
    (h' : Params.IsLabel G (zfNat n) i') : i = i' := by
  obtain ⟨q, hq, hd⟩ := h'
  obtain ⟨t, ht, hlt, d, hdq, rfl⟩ := h.exists_node hMV hT hY hv hG hq
  have hqt := (Params.cond_of_mem hMV hT hY hv hG hq).2.tree
  have hsn := mem_nums_lab.mp hdq
  have hp : ZFSet.pair (zfNat n) (zfNat d) ∈ snoc t (zfNat d) :=
    mem_snoc.mpr (.inl (by rw [dom_eq (hqt.seq ht), hlt]))
  exact (finSeqs_isFunction (hqt.seq hsn)).2 _ _ _ hp (hd _ hsn (mem_dom.mpr ⟨_, hp⟩))

/-- **The sequence of labels avoids thin sets.** -/
theorem Params.poset_avoidsThin (N : CTM.{u}) (hMN : M ⊆ N.carrier) (hT : T ∈ N.carrier)
    (hY : Y ∈ N.carrier) (hv : D.Valid N.carrier) (hTn : ∀ n : ℕ, zfNat n ∈ T) :
    AvoidsThin D.N N (D.poset hMN hT hY) := by
  intro G hG
  obtain ⟨g, hg, hgi⟩ := exists_labels N hMN hT hY hG
  obtain ⟨J, hJN, hJ⟩ := hasInjectionIn_omega_prod_omega (M := N.carrier)
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hω' : ZFSet.omega.{u} ∈ (N.extend _ hG).carrier := omega_mem
  obtain ⟨φ, hφ, hφi⟩ := exists_graph_of_primrec (V := N.carrier) Primrec₂.natPair
  have hφ' := hsub hφ
  choose z hzb hz using exists_isLabel hMN hT hY hv hG
  have hzi {n v : ℕ} (h : IsLabel G (zfNat n) (zfNat v)) : z n = v :=
    zfNat_injective (isLabel_unique hMN hT hY hv hG (hz n) h)
  refine ⟨z, mem_reals (P := fun k ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair n i) k ∈ φ ∧ ZFSet.pair n i ∈ g) (by zfdef) fun k ↦ ?_, hzb,
    fun S hS hSt ↦ ?_⟩
  · constructor
    · rintro ⟨_, hn, _, hi, hk, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := (hφi _ _ _).mp hk
      simpa using hzi ((hgi _ _).mp h).2.2
    · intro h
      have h : z k.unpair.1 = k.unpair.2 := h
      exact ⟨_, zfNat_mem_omega k.unpair.1, _, zfNat_mem_omega k.unpair.2,
        (hφi _ _ _).mpr (Nat.pair_unpair k).symm,
        (hgi _ _).mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _, h ▸ hz _⟩⟩
  -- The real which shows at each place the pair in `S`.
  have hS : natSet.{u} S ∈ N.carrier := hS
  have h1 : zfNat.{u} 1 ∈ N.carrier := trans hω (zfNat_mem_omega 1)
  let r := ZFSet.sep (fun p ↦ ∃ c ∈ ZFSet.omega.{u}, p = ZFSet.pair c (zfNat 1) ∧
    ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n j) c ∈ J ∧ ZFSet.pair (ZFSet.pair n j) k ∈ φ ∧ k ∈ natSet S)
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hr : r ∈ N.carrier := sep_mem_of_definable (by zfdef) (prod_mem hω hω)
  have hri {n j : ℕ} {c : ZFSet.{u}} (hc : c ∈ ZFSet.omega)
      (h : ZFSet.pair (ZFSet.pair (zfNat n) (zfNat j)) c ∈ J) :
      ZFSet.pair c (zfNat 1) ∈ r ↔ Nat.pair n j ∈ S := by
    rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hc, zfNat_mem_omega 1⟩)]
    constructor
    · rintro ⟨c', -, he, n', hn', j', hj', k, hk, hJ', hk', hkS⟩
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn'
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj'
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp (hJ.2 _
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n', zfNat_mem_omega j'⟩) _ hc h hJ')
      obtain rfl := zfNat_injective h2
      obtain rfl := zfNat_injective h3
      exact (hφi _ _ _).mp hk' ▸ zfNat_mem_natSet.mp hkS
    · exact fun hS ↦ ⟨c, hc, rfl, _, zfNat_mem_omega n, _, zfNat_mem_omega j, _,
        zfNat_mem_omega _, h, (hφi _ _ _).mpr rfl, zfNat_mem_natSet.mpr hS⟩
  obtain ⟨l, hl⟩ := exists_not_shows hMN hT hY hv hG hJ hJN hr
  refine eventually_atTop.mpr ⟨l, fun n hn hnS ↦ hl n hn (hTn n) _ (hz n) ?_⟩
  intro e _ hne j hj c hc hjc
  obtain rfl := D.width_N.eq hne
  obtain ⟨j, hjn, rfl⟩ := mem_zfNat_nat_iff.mp hj
  rw [hri hc hjc]
  exact ⟨fun h ↦ congrArg _ (hSt n j hjn _ (hzb n) h hnS), fun h ↦ zfNat_injective h ▸ hnS⟩

end TopologyByExample.Forcing.CreatureQSet

namespace TopologyByExample.Forcing.CreatureModel

open CreatureQSet PartitionTight TransitiveModel PartitionForcing

variable {M : CTM.{u}}

/-- The posets of trees for a set of indices given by a code avoid thin sets. -/
theorem fullPoset_avoidsThin (D : Params M.carrier) (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier)
    {d g : ZFSet.{u}} (hd : d ∈ N.carrier) (hg : g ∈ N.carrier) (hv : D.Valid N.carrier) :
    AvoidsThin D.N N (fullPoset D N.carrier hN hd hg) :=
  D.poset_avoidsThin N hN _ _ hv zfNat_mem_omega

/-- The numbers of labels are arithmetical in the reals of the model. -/
theorem ar_labels (D : Params M.carrier) :
    Ar (reals M.carrier) fun p : ℕ × ℕ ↦ p.2 < D.N p.1 := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h𝒩 := arithClosed_reals (V := M.carrier)
  have hν := D.width_N.mem
  obtain ⟨φ, hφ, hφi⟩ := exists_graph_of_primrec (V := M.carrier) Primrec₂.natPair
  have h : {k : ℕ | k.unpair.2 < D.N k.unpair.1} ∈ reals M.carrier :=
    mem_reals (P := fun k ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∃ e ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n v) k ∈ φ ∧ ZFSet.pair n e ∈ D.ν ∧ v ∈ e) (by zfdef) fun k ↦ by
      constructor
      · rintro ⟨_, hn, _, hv, e, -, hk, he, hve⟩
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
        obtain rfl := D.width_N.eq he
        obtain rfl := (hφi _ _ _).mp hk
        simpa using zfNat_mem_iff.mp hve
      · exact fun h ↦ ⟨_, zfNat_mem_omega k.unpair.1, _, zfNat_mem_omega k.unpair.2, _,
          zfNat_mem_omega _, (hφi _ _ _).mpr (Nat.pair_unpair k).symm, D.width_N.val _,
          zfNat_mem_iff.mpr h⟩
  refine ((MeasuredQSet.ar_mem h).comp h𝒩 (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2)
    Primrec₂.natPair).of_iff fun p ↦ ?_
  simp

end TopologyByExample.Forcing.CreatureModel
