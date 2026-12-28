/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitPairs
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionForcing.Nodes
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Trees thin for a family of closed sets

A set `R` of pairs `(i, t)` codes a family of closed subsets of Cantor space, the `i`-th
consisting of the points all of whose initial segments lie in the `i`-th row. A perfect tree is
thin when every row is nowhere dense in it. Below a thin tree we construct a point avoiding
countably many given rows, with a tree around it all of whose cones off the point contain
members of a prescribed pool of thin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

/-- The point `x` lies in the closed set coded by row `i`. -/
def RowBranch (R i x : ZFSet.{u}) : Prop :=
  ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → ZFSet.pair i t ∈ R

/-- Every row is closed under initial segments, and every point lies in only countably many of
the coded sets. -/
def PointCountable (V : Set ZFSet.{u}) (I R : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, ∀ t ∈ rndBinSeqs.{u}, ∀ s ∈ rndBinSeqs.{u}, s ⊆ t → ZFSet.pair i t ∈ R →
    ZFSet.pair i s ∈ R) ∧
  ∀ x ∈ V, IsPoint x → ∃ e ∈ V, ZFSet.IsFunc ZFSet.omega I e ∧
    ∀ i ∈ I, RowBranch R i x → ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ e

/-- A perfect tree in which every coded set is nowhere dense. -/
def IsThin (V : Set ZFSet.{u}) (I R T : ZFSet.{u}) : Prop :=
  IsSacksTree V T ∧ ∀ i ∈ I, ∀ t ∈ T, ∃ s ∈ T, t ⊆ s ∧ ZFSet.pair i s ∉ R

/-- A pool `E` of thin trees closed under cones, with countably many dense requirements. -/
structure Pool (V : Set ZFSet.{u}) [TransitiveModel V] (I R E D : ZFSet.{u}) : Prop where
  mem : E ∈ V
  req_mem : D ∈ V
  thin : ∀ r ∈ E, IsThin V I R r
  cone : ∀ r ∈ E, ∀ t ∈ r, subtreeAt r t ∈ E
  dense : ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ E, ∃ a, ZFSet.pair n a ∈ D ∧ a ⊆ r
  req : ∀ n a, ZFSet.pair n a ∈ D → a ∈ E

/-- A tree `T` around the point `y`. -/
structure Ray (E D T y : ZFSet.{u}) : Prop where
  point : IsPoint y
  sub : T ⊆ rndBinSeqs.{u}
  pre : ∀ v ∈ T, ∀ w ∈ rndBinSeqs.{u}, w ⊆ v → w ∈ T
  branch : ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → t ∈ T
  off : ∀ u ∈ T, ¬u ⊆ y → ∃ r ∈ E, u ∈ r ∧ r ⊆ T ∧ ∀ v ∈ r, v ⊆ u ∨ u ⊆ v
  split : ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ u ∈ T, t ⊆ u ∧ ¬u ⊆ y
  cones : ∀ n ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ s ∈ rndBinSeqs.{u},
    t ⊆ s ∧ s ⊆ y ∧ ∃ a, ZFSet.pair n a ∈ D ∧ ∀ v ∈ T, s ⊆ v → v ∈ a

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R E D T e r x y : ZFSet.{u}}

/-- Membership of a point in the coded sets is definable. -/
theorem definable_rowBranch (hR : R ∈ V) : Definable2 V (RowBranch R) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  unfold RowBranch
  zfdef

/-- One step in the construction of a point. -/
private def Next (I R E D e j r t r' t' : ZFSet.{u}) : Prop :=
  t' ∈ r' ∧ t ⊆ t' ∧ (∃ d ∈ rndBinSeqs.{u}, d ⊆ t' ∧ ¬ d ⊆ t) ∧ r' ⊆ r ∧
    (∀ v ∈ r', v ⊆ t' ∨ t' ⊆ v) ∧ (∃ u ∈ r, t ⊆ u ∧ ¬u ⊆ t' ∧ ¬t' ⊆ u) ∧
    (∃ a ∈ E, ZFSet.pair j a ∈ D ∧ r' ⊆ a) ∧
    ∀ i ∈ I, ZFSet.pair j i ∈ e → ZFSet.pair i t' ∉ R

private theorem exists_next (hE : Pool V I R E D) (he : ZFSet.IsFunc ZFSet.omega I e)
    {j r t : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) (hr : r ∈ E) (ht : t ∈ r) :
    ∃ r' ∈ E, ∃ t' ∈ rndBinSeqs.{u}, Next I R E D e j r t r' t' := by
  obtain ⟨s, hs, hts, h0, h1⟩ := (hE.thin r hr).1.exists_split ht
  have hrB := (hE.thin r hr).1.2.1
  have hc := hE.cone r hr _ h1
  obtain ⟨a, haD, har⟩ := hE.dense j hj _ hc
  have haE := hE.req _ _ haD
  have haT := (hE.thin a haE).1
  obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (hrB h1)
  obtain ⟨v, hv, -, hd⟩ := exists_long haT haT.2.2.1 n
  have hsv : snoc s (zfNat 1) ⊆ v := subset_of_comparable (hrB h1) (haT.2.1 hv)
    (ZFSet.mem_sep.mp (har hv)).2.symm (hn ▸ hd)
  obtain ⟨i, hi⟩ := mem_dom.mp ((dom_eq_of_isFunc he).symm ▸ hj)
  obtain ⟨t', ht', hvt, hni⟩ := (hE.thin a haE).2 i (ZFSet.pair_mem_prod.mp (he.1 hi)).2 v hv
  have hst : snoc s (zfNat 1) ⊆ t' := fun _ h ↦ hvt (hsv h)
  have hpt : ∀ {b c : ZFSet.{u}}, ZFSet.pair (dom s) b ∈ t' → ZFSet.pair (dom s) c ∈ t' → b = c :=
    fun h h' ↦ (finSeqs_isFunction (node_fin (haT.2.1 ht'))).2 _ _ _ h h'
  have h1t : ZFSet.pair (dom s) (zfNat 1) ∈ t' := hst (mem_snoc.mpr (.inl rfl))
  refine ⟨_, hE.cone a haE t' ht', t', haT.2.1 ht',
    ZFSet.mem_sep.mpr ⟨ht', .inl fun _ h ↦ h⟩, fun _ h ↦ hst (subset_snoc _ _ (hts h)),
    ⟨_, hrB h1, hst, fun h ↦ ?_⟩, fun _ h ↦
      (ZFSet.mem_sep.mp (har (ZFSet.mem_sep.mp h).1)).1, fun v hv ↦ (ZFSet.mem_sep.mp hv).2,
    ⟨_, h0, fun _ h ↦ subset_snoc _ _ (hts h), fun h ↦ ?_, fun h ↦ ?_⟩,
    ⟨a, haE, haD, fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩,
    fun i' _ hi' ↦ ?_⟩
  · have hm : dom s ∈ dom s := mem_dom.mpr ⟨_, hts (h (mem_snoc.mpr (.inl rfl)))⟩
    exact ZFSet.mem_irrefl _ hm
  · exact empty_ne_zfNat_one (hpt (h (mem_snoc.mpr (.inl rfl))) h1t)
  · exact empty_ne_zfNat_one ((finSeqs_isFunction (node_fin (hrB h0))).2 _ _ _
      (mem_snoc.mpr (.inl rfl)) (h h1t))
  · rwa [(isFunction_of_isFunc he).2 _ _ _ hi' hi]

private theorem definable_next (hI : I ∈ V) (hR : R ∈ V) (hE : E ∈ V) (hD : D ∈ V)
    (he : e ∈ V) :
    DefinablePred V (fun ρ ↦ Next I R E D e (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  unfold Next
  zfdef

/-- Below a member of the pool there is a tree around a point which lies in none of the
countably many closed sets listed by `e`. -/
theorem exists_ray (hE : Pool V I R E D) (hI : I ∈ V) (hR : R ∈ V) (he : e ∈ V)
    (hef : ZFSet.IsFunc ZFSet.omega I e) (hr : r ∈ E) :
    ∃ T ∈ V, ∃ y ∈ V, T ⊆ r ∧ Ray E D T y ∧
      ∀ i ∈ I, (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ e) → ¬RowBranch R i y := by
  have hbV : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have ht0 := (hE.thin r hr).1.2.2.1
  obtain ⟨f, hf, hF, q, t, hq0, ht0', hft, hs⟩ := partial_sequence hE.mem hbV hr
    empty_mem_rndBinSeqs (definable_next hI hR hE.mem hE.req_mem he)
  have hq (j : ℕ) : q j ∈ E := by
    have h := apply_mem_codomain hF (zfNat_mem_omega j)
    rw [hft] at h
    exact (ZFSet.pair_mem_prod.mp h).1
  have hstep (j : ℕ) (h : t j ∈ q j) : Next I R E D e (zfNat j) (q j) (t j) (q (j+1)) (t (j+1)) :=
    hs j (exists_next hE hef (zfNat_mem_omega j) (hq j) h)
  have htq (j : ℕ) : t j ∈ q j := by
    induction j with
    | zero => rw [hq0, ht0']; exact ht0
    | succ j ih => exact (hstep j ih).1
  have hN (j : ℕ) := hstep j (htq j)
  clear hstep hs
  have htB (j : ℕ) : t j ∈ rndBinSeqs.{u} := (hE.thin _ (hq j)).1.2.1 (htq j)
  have htm {i j : ℕ} (h : i ≤ j) : t i ⊆ t j := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ h ↦ (hN _).2.1 (ih h)
  have hqm {i j : ℕ} (h : i ≤ j) : q j ⊆ q i := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ h ↦ ih ((hN _).2.2.2.1 h)
  have hlen (j : ℕ) : zfNat j ⊆ dom (t j) := by
    induction j with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ j ih =>
      obtain ⟨m, hm, -⟩ := exists_isFunc_of_mem_rndBinSeqs (htB j)
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs (htB (j+1))
      rw [hn]
      rw [hm] at ih
      refine zfNat_subset_iff.mpr (Nat.succ_le_of_lt (lt_of_le_of_lt (zfNat_subset_iff.mp ih) ?_))
      by_contra hle
      obtain ⟨d, hd, hdt, hnd⟩ := (hN j).2.2.1
      have hle' : dom (t (j+1)) ⊆ dom (t j) := hm ▸ hn ▸ zfNat_subset_iff.mpr (not_lt.mp hle)
      exact hnd ((finSeqs_eq_of_subset_dom (node_fin (htB j)) (node_fin (htB (j+1)))
        (hN j).2.1 hle').symm ▸ hdt)
  let T := ZFSet.sep (fun u ↦ ∀ j ∈ ZFSet.omega.{u}, ∀ a ∈ E, ∀ b ∈ rndBinSeqs.{u},
    ZFSet.pair j (ZFSet.pair a b) ∈ f → b ⊆ u → u ∈ a) r
  let y := ZFSet.sep (fun p ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ E, ∃ b ∈ rndBinSeqs.{u},
    ZFSet.pair j (ZFSet.pair a b) ∈ f ∧ p ∈ b) (ZFSet.prod ZFSet.omega (zfNat 2))
  have hEV := hE.mem
  have hTV : T ∈ V := sep_mem_of_definable (by zfdef) (trans hE.mem hr)
  have hyV : y ∈ V := sep_mem_of_definable (by zfdef)
    (prod_mem omega_mem (trans omega_mem (zfNat_mem_omega 2)))
  have hpair (j : ℕ) : ZFSet.pair (zfNat j) (ZFSet.pair (q j) (t j)) ∈ f :=
    hft j ▸ pair_apply_mem (isFunction_of_isFunc hF)
      ((dom_eq_of_isFunc hF).symm ▸ zfNat_mem_omega j)
  have huniq {j : ℕ} {a b : ZFSet.{u}} (h : ZFSet.pair (zfNat j) (ZFSet.pair a b) ∈ f) :
      a = q j ∧ b = t j :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hF).2 _ _ _ h (hpair j))
  have hT (u) : u ∈ T ↔ u ∈ r ∧ ∀ j : ℕ, t j ⊆ u → u ∈ q j := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨fun h j ↦
      h _ (zfNat_mem_omega j) _ (hq j) _ (htB j) (hpair j), fun h j hj a _ b _ hab ↦ ?_⟩)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨rfl, rfl⟩ := huniq hab
    exact h j
  have hy (p) : p ∈ y ↔ ∃ j : ℕ, p ∈ t j := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, j, hj, a, _, b, _, hab, hp⟩ ↦ ?_, fun ⟨j, hp⟩ ↦ ⟨?_,
      _, zfNat_mem_omega j, _, hq j, _, htB j, hpair j, hp⟩⟩
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, (huniq hab).2 ▸ hp⟩
    · obtain ⟨n, -, hn⟩ := exists_isFunc_of_mem_rndBinSeqs (htB j)
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hn.1 hp)
      exact ZFSet.pair_mem_prod.mpr
        ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha, hb⟩
  have hyp : IsPoint y := point_of_chain htB (fun j ↦ (hN j).2.1) hlen hy
  have hyf := isFunction_of_isFunc hyp
  have hty (j : ℕ) : t j ⊆ y := fun p hp ↦ (hy p).mpr ⟨j, hp⟩
  have hinit {u} (hu : u ∈ rndBinSeqs.{u}) (h : u ⊆ y) : ∃ j, u ⊆ t j := by
    obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs hu
    exact ⟨n, node_subset hyf hu h (hty n) (hn ▸ hlen n)⟩
  have hbranch (u) (hu : u ∈ rndBinSeqs.{u}) (h : u ⊆ y) : u ∈ T := by
    obtain ⟨n, hn⟩ := hinit hu h
    have hall (j : ℕ) : u ∈ q j :=
      (hE.thin _ (hq j)).1.prefix_mem (hqm (le_max_left j n) (htq (max j n))) (node_fin hu)
        fun _ h ↦ htm (le_max_right j n) (hn h)
    exact (hT u).mpr ⟨hq0 ▸ hall 0, fun j _ ↦ hall j⟩
  have hTr : T ⊆ r := fun u hu ↦ ((hT u).mp hu).1
  have hrB := (hE.thin r hr).1.2.1
  have hpre (v) (hv : v ∈ T) (w) (hw : w ∈ rndBinSeqs.{u}) (h : w ⊆ v) : w ∈ T := by
    obtain ⟨hvr, hv⟩ := (hT v).mp hv
    exact (hT w).mpr ⟨(hE.thin r hr).1.prefix_mem hvr (node_fin hw) h, fun j hj ↦
      (hE.thin _ (hq j)).1.prefix_mem (hv j fun _ h' ↦ h (hj h')) (node_fin hw) h⟩
  refine ⟨T, hTV, y, hyV, hTr, ⟨hyp, fun _ h ↦ hrB (hTr h), hpre, hbranch, ?_, ?_, ?_⟩, ?_⟩
  · intro u hu hny
    have huB := hrB (hTr hu)
    have hex : ∃ k, ¬t k ⊆ u := by
      by_contra h
      push Not at h
      obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs huB
      obtain ⟨j, hj⟩ := mem_dom.mp (finSeqs_subset_dom_of_subset (h (n+1))
        (hlen (n+1) (zfNat_mem_iff.mpr n.lt_succ_self)))
      exact ZFSet.mem_irrefl _ (hn ▸ mem_dom.mpr ⟨j, hj⟩)
    classical
    let k := Nat.find hex
    have hk : ¬t k ⊆ u := Nat.find_spec hex
    have hk0 : k ≠ 0 := fun h ↦ hk (by rw [h, ht0']; exact ZFSet.empty_subset _)
    obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hk0
    have hju : t j ⊆ u := by
      by_contra h
      exact Nat.find_min hex (show j < k by omega) h
    have huq := ((hT u).mp hu).2 j hju
    have hcomp : ∀ i, ∀ v ∈ rndBinSeqs.{u}, u ⊆ v → t i ⊆ v → i ≤ j := by
      intro i v hv huv hiv
      by_contra hij
      have hki : t k ⊆ t i := htm (by omega)
      rcases node_comparable (finSeqs_isFunction (node_fin hv)) huB (htB k) huv
        (fun _ h ↦ hiv (hki h)) with h | h
      · exact hny fun _ h' ↦ hty k (h h')
      · exact hk h
    refine ⟨_, hE.cone _ (hq j) u huq, ZFSet.mem_sep.mpr ⟨huq, .inl fun _ h ↦ h⟩, fun v hv ↦ ?_,
      fun v hv ↦ (ZFSet.mem_sep.mp hv).2⟩
    obtain ⟨hvq, h | h⟩ := ZFSet.mem_sep.mp hv
    · exact hpre u hu v ((hE.thin _ (hq j)).1.2.1 hvq) h
    · exact (hT v).mpr ⟨hq0 ▸ hqm (Nat.zero_le j) hvq, fun i hi ↦
        hqm (hcomp i v ((hE.thin _ (hq j)).1.2.1 hvq) h hi) hvq⟩
  · intro v hv hvy
    obtain ⟨j, hj⟩ := hinit hv hvy
    obtain ⟨u, hu, htu, hn, hn'⟩ := (hN j).2.2.2.2.2.1
    have huB := (hE.thin _ (hq j)).1.2.1 hu
    refine ⟨u, (hT u).mpr ⟨hq0 ▸ hqm (Nat.zero_le j) hu, fun i hi ↦ hqm ?_ hu⟩,
      fun _ h ↦ htu (hj h), fun h ↦ ?_⟩
    · by_contra hij
      exact hn' fun _ h ↦ hi (htm (show j + 1 ≤ i by omega) h)
    · rcases node_comparable hyf huB (htB (j+1)) h (hty _) with h | h
      · exact hn h
      · exact hn' h
  · intro n hn v hv hvy
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, -, haD, ha⟩ := (hN n).2.2.2.2.2.2.1
    have key (s) (h : t (n+1) ⊆ s) (w) (hw : w ∈ T) (hsw : s ⊆ w) : w ∈ a :=
      ha (((hT w).mp hw).2 (n+1) fun _ h' ↦ hsw (h h'))
    rcases node_comparable hyf hv (htB (n+1)) hvy (hty _) with h | h
    · exact ⟨_, htB (n+1), h, hty _, a, haD, key _ fun _ h ↦ h⟩
    · exact ⟨v, hv, fun _ h ↦ h, hvy, a, haD, key _ h⟩
  · rintro i hi ⟨n, hn, hni⟩ hb
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (hN n).2.2.2.2.2.2.2 i hi hni (hb _ (htB _) (hty _))

end TopologyByExample.Forcing.PartitionForcing
