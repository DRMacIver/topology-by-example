/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Formula
public import TopologyByExample.Forcing.CreatureTower.Step
public import TopologyByExample.Forcing.ProperPreservation.Iterate
import all TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Decoding the tower from the generic filter

In an iteration which uses the forcings for towers at the stages in `E`, the set decoded from a
coordinate in `E` of the generic filter is the set added by the forcing at this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias TreePoset PPointLimit

section Real

variable {N : Set ZFSet.{u}} [TransitiveModel N] {H : ZFSet.{u}} {hH : Coideal N H}
  {G : Set ZFSet.{u}}

/-- The values of the generic real are determined by the elements which are common to all members
of a condition of the filter. -/
theorem mem_towerSet_iff (hG : IsGeneric (towerPoset hH) G) {n : ZFSet.{u}} :
    n ∈ towerSet N G ↔ ∃ k ∈ ZFSet.omega, ∃ c ∈ G, ∀ t ∈ c, ZFSet.pair k n ∈ t := by
  rw [towerSet, mem_ran]
  refine exists_congr fun k ↦ ⟨fun h ↦ ?_, ?_⟩
  · refine ⟨(ZFSet.pair_mem_prod.mp ((isFunc_real hG).1 h)).1, ?_⟩
    obtain ⟨s, A, hA, hs, hk⟩ := mem_real.mp h
    refine ⟨_, hs, fun t ht ↦ ?_⟩
    obtain ⟨l, -, rfl⟩ := (mem_code hA.seq hA.inf.1).mp ht
    exact subset_snoc _ _ hk
  · rintro ⟨-, c, hc, h⟩
    obtain ⟨s, A, hA, rfl⟩ := (mem_towerP hH).mp (hG.subset hc)
    refine mem_real.mpr ⟨s, A, hA.toCond, hc, ?_⟩
    obtain ⟨a, ha⟩ := nonempty_of_inf hA.inf
    obtain ⟨b, hb, hab⟩ := hA.inf.2 a (hA.inf.1 ha)
    have h1 := mem_snoc.mp (h _ ((mem_code hA.seq hA.inf.1).mpr ⟨a, ha, rfl⟩))
    have h2 := mem_snoc.mp (h _ ((mem_code hA.seq hA.inf.1).mpr ⟨b, hb, rfl⟩))
    refine h1.elim (fun h1 ↦ h2.elim (fun h2 ↦ ?_) id) id
    obtain rfl := (ZFSet.pair_inj.mp (h1.symm.trans h2)).2
    exact (ZFSet.mem_irrefl _ hab).elim

end Real

variable {M : CTM.{u}} {κ E : ZFSet.{u}} {S : CSIterSpec M κ}

/-- At the stages in `E` the iteration uses the forcings which prolong the tower. -/
structure UsesTower (S : CSIterSpec M κ) (E : ZFSet.{u}) : Prop where
  /-- The set of stages belongs to the model. -/
  mem : E ∈ M.carrier
  /-- The names of the conditions are nice names. -/
  names : ∀ β ∈ κ, β ∈ E → ∀ P le, S.stageB β P le = (towerData M.carrier mem).names P le
  /-- The iterand is the forcing for the tower decoded from the generic filter. -/
  eval : ∀ β (hβ : β ∈ κ), β ∈ E → ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hβ)) K),
    (csIterStageQ M S hβ).eval hK = stepPoset (M.extend _ hK).carrier
      (tower (M.extend _ hK).carrier E (genericSet (P S (ZFSet.mem_insert_of_mem κ hβ)) K))
  /-- All iterands are proper. -/
  proper : CSIterAllProper M S

/-- The value of a nice name for a subset of `X`. -/
theorem mem_val_names {D : BoundedQSet.Described M.carrier} {R : ForcingPoset M.carrier}
    (ho : R.one = ∅) {K : Set ZFSet.{u}} (hK : IsGeneric R K) {σ t : ZFSet.{u}}
    (hσ : σ ∈ D.names R.P R.le) :
    t ∈ val K σ ↔ t ∈ D.X ∧ ∃ q ∈ K, ZFSet.pair (check ∅ t) q ∈ σ := by
  have h0 : (∅ : ZFSet.{u}) ∈ K := ho ▸ hK.one_mem
  have hs := ((mem_powN R.P_mem (checkN_mem D.X_mem)).mp
    (ZFSet.mem_sep.mp (show σ ∈ PartitionForcing.Different.niceN M.carrier _ _ _ from hσ)).1).2
  rw [mem_val]
  constructor
  · rintro ⟨c, q, hc, hq, rfl⟩
    obtain ⟨x, hx, rfl⟩ := mem_checkN.mp (ZFSet.pair_mem_prod.mp (hs hc)).1
    rw [val_check h0]
    exact ⟨hx, q, hq, hc⟩
  · rintro ⟨-, q, hq, h⟩
    exact ⟨_, q, h, hq, val_check h0 t⟩

variable (hS : UsesTower S E) {γ δ ξ : ZFSet.{u}} {hγ : γ ∈ insert κ κ} {hδ : δ ∈ insert κ κ}
  {G : Set ZFSet.{u}}

include hS

/-- The name used by a condition at a stage in `E`. -/
theorem coord_name {p σ : ZFSet.{u}} (hξ : ξ ∈ κ) (hξE : ξ ∈ E) (hp : p ∈ (P S hγ).P)
    (h : ZFSet.pair ξ σ ∈ p) : ξ ∈ γ ∧ ξ ∈ dom p ∧ apply p ξ = σ ∧
      σ ∈ (towerData M.carrier hS.mem).names (P S (ZFSet.mem_insert_of_mem κ hξ)).P
        (P S (ZFSet.mem_insert_of_mem κ hξ)).le := by
  obtain ⟨-, hpf, hd, -, h'⟩ := (mem_csIterP S hγ).mp hp
  have hξd : ξ ∈ dom p := mem_dom.mpr ⟨_, h⟩
  have he := apply_eq_of_mem hpf h
  refine ⟨hd hξd, hξd, he, ?_⟩
  have := (h' ξ (hd hξd) hξd).1
  rw [he] at this
  rw [← hS.names ξ hξ hξE]
  exact csIterStageQ_B S hξ ▸ this

omit hS in
/-- The part of a condition below a stage. -/
theorem restrict_mem_filter (hδγ : δ ⊆ γ) (hG : IsGeneric (P S hγ) G) {p : ZFSet.{u}}
    (hp : p ∈ G) : restrict p δ ∈ {p | p ∈ (P S hδ).P ∧ p ∈ G} := by
  have hr := (csIter_le_restrict S hδ hγ (.refl (hG.subset hp))).mem_left
  have h := csIter_le_restrict_self S hδ hγ hδγ (hG.subset hp)
  exact ⟨hr, hG.upward hp h.mem_right h⟩

/-- The decoded set does not depend on the later part of the filter. -/
theorem coordSet_restrict (hδγ : δ ⊆ γ) (hG : IsGeneric (P S hγ) G) (hξ : ξ ∈ κ) (hξE : ξ ∈ E)
    (hξδ : ξ ∈ δ) : coordSet (genericSet (P S hδ) {p | p ∈ (P S hδ).P ∧ p ∈ G}) ξ =
      coordSet (genericSet (P S hγ) G) ξ := by
  have hg {p} : p ∈ genericSet (P S hγ) G ↔ p ∈ G := mem_genericSet hG.subset
  have hd (p) : p ∈ genericSet (P S hδ) {p | p ∈ (P S hδ).P ∧ p ∈ G} ↔ p ∈ (P S hδ).P ∧ p ∈ G :=
    mem_genericSet (csIter_generic_restrict S hδ hγ hδγ hG).subset
  have hξδ' : ξ ⊆ δ := (csIter_isOrdinal S hδ).isTransitive _ hξδ
  ext n
  refine ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
  refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
  have key {p σ : ZFSet.{u}} (hp : p ∈ (P S hδ).P) (h : ZFSet.pair ξ σ ∈ p) (t : ZFSet.{u}) :
      (∃ q ∈ genericSet (P S hδ) {p | p ∈ (P S hδ).P ∧ p ∈ G}, ZFSet.pair (check ∅ t) q ∈ σ) ↔
        ∃ q ∈ genericSet (P S hγ) G, ZFSet.pair (check ∅ t) q ∈ σ := by
    have hσ := (coord_name hS hξ hξE hp h).2.2.2
    have hs := ((mem_powN (P S _).P_mem (checkN_mem (towerData M.carrier hS.mem).X_mem)).mp
      (ZFSet.mem_sep.mp (show σ ∈ PartitionForcing.Different.niceN M.carrier _ _ _ from hσ)).1).2
    refine exists_congr fun q ↦ and_congr_left fun hq ↦ ?_
    rw [hg, hd]
    exact and_iff_right (lift_le hδ hξδ' (.refl (ZFSet.pair_mem_prod.mp (hs hq)).2)).mem_left
  constructor
  · rintro ⟨p, hp, σ, h, h'⟩
    have hp := (hd p).mp hp
    exact ⟨p, hg.mpr hp.2, σ, h, fun t ht hq ↦ h' t ht ((key hp.1 h t).mpr hq)⟩
  · rintro ⟨p, hp, σ, h, h'⟩
    have hr := restrict_mem_filter (hδ := hδ) hδγ hG (hg.mp hp)
    have h2 : ZFSet.pair ξ σ ∈ restrict p δ := mem_restrict.mpr ⟨h, ξ, hξδ, σ, rfl⟩
    exact ⟨_, (hd _).mpr hr, σ, h2, fun t ht hq ↦ h' t ht ((key hr.1 h2 t).mp hq)⟩

/-- **Decoding.** The set decoded from the coordinate `ξ` is added over the model of the stage `ξ`
by the forcing for the tower of this stage, and this gives the model of the next stage. -/
theorem exists_coord_succ (hG : IsGeneric (P S hγ) G) (hξ : ξ ∈ κ) (hξE : ξ ∈ E) (hξγ : ξ ∈ γ)
    (hH : ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hξ)) K),
      Coideal (M.extend _ hK).carrier (positive (M.extend _ hK).carrier
        (tower (M.extend _ hK).carrier E (genericSet (P S (ZFSet.mem_insert_of_mem κ hξ)) K)))) :
    let hK := csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hξ) hγ
      ((csIter_isOrdinal S hγ).isTransitive _ hξγ) hG
    ∃ H, ∃ hH' : IsGeneric (towerPoset (hH _ hK)) H,
      (∀ (hs : insert ξ ξ ∈ insert κ κ)
        (hJ : IsGeneric (P S hs) {p | p ∈ (P S hs).P ∧ p ∈ G}),
        (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH').carrier) ∧
      ((M.extend _ hK).extend _ hH').carrier ⊆ (M.extend _ hG).carrier ∧
      (∃ p ∈ G, ∃ σ, ZFSet.pair ξ σ ∈ p) ∧
      coordSet (genericSet (P S hγ) G) ξ = towerSet (M.extend _ hK).carrier H := by
  intro hK
  have hγo := csIter_isOrdinal S hγ
  have hsγ : insert ξ ξ ⊆ γ := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hξγ, hγo.isTransitive _ hξγ hx]
  have hs : insert ξ ξ ∈ insert κ κ := by
    have hκ := S.κ_ord
    rcases (ZFSet.isOrdinal_succ (hκ.mem hξ)).mem_trichotomous hκ with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact h ▸ ZFSet.mem_insert _ _
    · rcases ZFSet.mem_insert_iff.mp h with h | h
      · exact (ZFSet.mem_irrefl κ (h ▸ hξ)).elim
      · exact (ZFSet.mem_asymm h hξ).elim
  have hJ := csIter_generic_restrict S hs hγ hsγ hG
  let s : CSIterSucc.Stage := ⟨M, _, S, ξ, hξ, hs, _, hJ⟩
  have he : s.K = {p | p ∈ (P S (ZFSet.mem_insert_of_mem κ hξ)).P ∧ p ∈ G} :=
    Set.ext fun p ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦
      ⟨h.1, (lift_le hs s.lo_subset (.refl h.1)).mem_left, h.2⟩⟩
  obtain ⟨H, hH', hext, h1, h2⟩ := PartitionForcing.split_full s hK he
    ((hS.eval ξ hξ hξE _ hK).trans (stepPoset_pos (hH _ hK)))
  refine ⟨H, hH', fun _ _ ↦ hext, ?_, ?_, ?_⟩
  · rw [← hext]
    exact ProperPreservation.restrict_extension_subset hsγ hG
  · obtain ⟨p, hp, hd, -⟩ := h1 _ hH'.one_mem
    exact ⟨p, hp.2, mem_dom.mp hd⟩
  · rw [← coordSet_restrict hS (hδ := hs) hsγ hG hξ hξE (ZFSet.mem_insert _ _)]
    have hgJ {p} : p ∈ genericSet (P S hs) {p | p ∈ (P S hs).P ∧ p ∈ G} ↔
        p ∈ (P S hs).P ∧ p ∈ G := mem_genericSet hJ.subset
    ext n
    rw [mem_towerSet_iff hH']
    have hval {p σ t : ZFSet.{u}} (hp : p ∈ (P S hs).P) (h : ZFSet.pair ξ σ ∈ p) :
        t ∈ val {p | p ∈ (P S (ZFSet.mem_insert_of_mem κ hξ)).P ∧ p ∈ G} σ ↔
          t ∈ finSeqs ZFSet.omega ∧ ∃ q ∈ genericSet (P S hs) {p | p ∈ (P S hs).P ∧ p ∈ G},
            ZFSet.pair (check ∅ t) q ∈ σ := by
      have hσ := (coord_name hS hξ hξE hp h).2.2.2
      have hs' := ((mem_powN (P S _).P_mem (checkN_mem (towerData M.carrier hS.mem).X_mem)).mp
        (ZFSet.mem_sep.mp (show σ ∈ PartitionForcing.Different.niceN M.carrier _ _ _
          from hσ)).1).2
      refine (mem_val_names rfl hK hσ).trans (and_congr_right fun _ ↦ exists_congr fun q ↦
        and_congr_left fun hq ↦ ?_)
      rw [hgJ]
      have hqP := (ZFSet.pair_mem_prod.mp (hs' hq)).2
      exact ⟨fun h ↦ ⟨(lift_le hs s.lo_subset (.refl h.1)).mem_left, h.2⟩, fun h ↦ ⟨hqP, h.2⟩⟩
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, k, hk, p, hp, σ, h, h'⟩
      have hp := hgJ.mp hp
      obtain ⟨-, hd, hσ, -⟩ := coord_name hS hξ hξE hp.1 h
      refine ⟨k, hk, _, h2 p hp hd, fun t ht ↦ ?_⟩
      obtain ⟨ht, hq⟩ := (hval hp.1 h).mp (hσ ▸ ht)
      exact h' t ht hq
    · rintro ⟨k, hk, c, hc, h⟩
      obtain ⟨p, hp, hd, rfl⟩ := h1 c hc
      have hpf := ((mem_csIterP S hs).mp hp.1).2.1
      have hpp := pair_apply_mem hpf hd
      refine ⟨?_, k, hk, p, hgJ.mpr hp, _, hpp, fun t ht hq ↦ h t ((hval hp.1 hpp).mpr ⟨ht, hq⟩)⟩
      exact (towerSet_inf hH').1 ((mem_towerSet_iff hH').mpr ⟨k, hk, _, hc, h⟩)

/-- The set decoded from the coordinate `ξ` is added over the model of the stage `ξ` by the forcing
for the tower of this stage. -/
theorem exists_coord (hG : IsGeneric (P S hγ) G) (hξ : ξ ∈ κ) (hξE : ξ ∈ E) (hξγ : ξ ∈ γ)
    (hH : ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hξ)) K),
      Coideal (M.extend _ hK).carrier (positive (M.extend _ hK).carrier
        (tower (M.extend _ hK).carrier E (genericSet (P S (ZFSet.mem_insert_of_mem κ hξ)) K)))) :
    let hK := csIter_generic_restrict S (ZFSet.mem_insert_of_mem κ hξ) hγ
      ((csIter_isOrdinal S hγ).isTransitive _ hξγ) hG
    ∃ H, ∃ hH' : IsGeneric (towerPoset (hH _ hK)) H,
      ((M.extend _ hK).extend _ hH').carrier ⊆ (M.extend _ hG).carrier ∧
      (∃ p ∈ G, ∃ σ, ZFSet.pair ξ σ ∈ p) ∧
      coordSet (genericSet (P S hγ) G) ξ = towerSet (M.extend _ hK).carrier H := by
  let ⟨H, hH', _, h⟩ := exists_coord_succ hS hG hξ hξE hξγ hH
  exact ⟨H, hH', h⟩

end TopologyByExample.Forcing.CreatureTower
