/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.OstaszewskiTrees.TreeExtend
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.OstaszewskiTrees.Active
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.SubOstaszewski.Internal

/-!
# A countably compact dense system from diamond

A diamond sequence `D` lists all countable sets of countable ordinals. The rows of the system are
chosen by recursion such that all active sets of the list accumulate at the new point and stay
uncovered. A set `D b` which is cofinal in `b` is active at all later stages, so that the system is
dense. If a sequence has the range `D b`, then either this set is active at `b` and accumulates at
`b`, or it is covered by finitely many compact sets. So the sequence has a cluster point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem

variable {M : Set ZFSet.{u}} [TransitiveModel M] {o d : Ordinal.{u}} {D H r y z : ZFSet.{u}}

/-- The set `t` is listed at some `b ≤ d` and is not covered by finitely many sets attached to
points below `d`. -/
private def Active (N : Ordinal.{u} → ℕ → Set Ordinal.{u}) (D : ZFSet.{u}) (d b : Ordinal.{u})
    (t : Set Ordinal.{u}) : Prop :=
  listed D b t ∧ b ≤ d ∧ ∀ s : Finset (Ordinal.{u} × ℕ), (∀ p ∈ s, p.1 < d) →
    ∃ x ∈ t, ∀ p ∈ s, x ∉ N p.1 p.2

private theorem uncovered_iff (ho : o.toZFSet ∈ M) (hd : d < o) (hz : z ⊆ o.toZFSet)
    (hrr : ∀ a < d, ∀ n : ℕ, Nb r a.toZFSet (zfNat n) a.toZFSet) :
    (∀ s ∈ nsvFinSubsetsIn M (ZFSet.prod o.toZFSet ZFSet.omega), Below s d.toZFSet ZFSet.omega →
      ∃ x ∈ z, ¬ Covered r s d.toZFSet ZFSet.omega x) ↔
    ∀ s : Finset (Ordinal.{u} × ℕ), (∀ p ∈ s, p.1 < d) →
      ∃ x ∈ {x : Ordinal.{u} | x.toZFSet ∈ z}, ∀ p ∈ s, x ∉ sys r p.1 p.2 := by
  have hnb {a : Ordinal.{u}} (ha : a < d) {n : ℕ} {b : Ordinal.{u}} :
      b ∈ sys r a n ↔ Nb r a.toZFSet (zfNat n) b.toZFSet :=
    ⟨fun h ↦ h.elim (fun h ↦ h ▸ hrr a ha n) id, Or.inr⟩
  constructor
  · intro h s hs
    obtain ⟨t, ht, htd, hts⟩ := exists_code ho hd.le s hs
    obtain ⟨x, hx, hxt⟩ := h t ht htd
    obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq (hz hx)
    exact ⟨x, hx, fun p hp hxp ↦ hxt ((covered_iff hts).mpr
      ⟨p, hp, hs p hp, (hnb (hs p hp)).mp hxp⟩)⟩
  · intro h t ht htd
    obtain ⟨s, hs⟩ := exists_decode (prod_mem ho omega_mem) ht
    have hsd : ∀ p ∈ s, p.1 < d := fun p hp ↦ by
      obtain ⟨a, ha, k, -, he⟩ := htd _ ((hs p.1 p.2).mpr hp)
      exact Ordinal.toZFSet_mem_toZFSet_iff.mp ((ZFSet.pair_inj.mp he).1 ▸ ha)
    obtain ⟨x, hx, hxs⟩ := h s hsd
    refine ⟨x.toZFSet, hx, fun hc ↦ ?_⟩
    obtain ⟨p, hp, hpd, hxp⟩ := (covered_iff hs).mp hc
    exact hxs p hp ((hnb hpd).mpr hxp)

/-- The pairs of the list `D` which are active at `d`. -/
private noncomputable def act (w F D d r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ b z, p = ZFSet.pair b z ∧ (b ∈ d ∨ b = d) ∧
    ∀ s ∈ F, Below s d w → ∃ x ∈ z, ¬ Covered r s d w x) D

private theorem mem_act {w F D d r b z : ZFSet.{u}} : ZFSet.pair b z ∈ act w F D d r ↔
    ZFSet.pair b z ∈ D ∧ (b ∈ d ∨ b = d) ∧
      ∀ s ∈ F, Below s d w → ∃ x ∈ z, ¬ Covered r s d w x := by
  rw [act, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨b, z, rfl, h⟩⟩
  rintro ⟨_, _, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

private theorem act_mem {w F D d r : ZFSet.{u}} (hw : w ∈ M) (hF : F ∈ M) (hD : D ∈ M)
    (hd : d ∈ M) (hr : r ∈ M) : act w F D d r ∈ M := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ b z, ρ 0 = ZFSet.pair b z ∧
      (b ∈ ρ 3 ∨ b = ρ 3) ∧ ∀ s ∈ ρ 2, Below s (ρ 3) (ρ 1) →
        ∃ x ∈ z, ¬ Covered (ρ 4) s (ρ 3) (ρ 1) x) :=
    .bex_pair 0 (((PureDelta0.mem 1 5).or (PureDelta0.eq 1 5)).and (.ball 4
      ((delta0_below 0 6 4).imp (.bex 1 (delta0_covered 8 1 7 5 0).not))))
  exact sep_mem_of_definable ((h.toDefinable1 (M := M) [w, F, d, r]
    (by simp [hw, hF, hd, hr])).of_iff fun _ _ ↦ Iff.rfl) hD

private theorem stageAct_iff {w κ F : ZFSet.{u}} {d : ZFSet.{u}} :
    StageAct w κ D F ∅ d r y ↔ StageIn w κ (act w F D d r) F d r y := by
  have hno {b z : ZFSet.{u}} (h : ZFSet.pair b z ∈ (∅ : ZFSet.{u})) : False :=
    ZFSet.notMem_empty _ h
  constructor
  · rintro ⟨⟨h₁, h₂, h₃, h₄, h₅, -, -⟩, h⟩
    have h' (b) (hb : b ∈ κ) (z) (hz : ZFSet.pair b z ∈ act w F D d r) :=
      have hz := mem_act.mp hz
      h b hb z (mem_ran.mpr ⟨_, hz.1⟩) hz.1 hz.2.1 hz.2.2
    exact ⟨h₁, h₂, h₃, h₄, h₅, fun b hb z _ hz _ ↦ (h' b hb z hz).1,
      fun b hb z _ hz _ ↦ (h' b hb z hz).2⟩
  · rintro ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩
    refine ⟨⟨h₁, h₂, h₃, h₄, h₅, fun _ _ _ _ h ↦ (hno h).elim, fun _ _ _ _ h ↦ (hno h).elim⟩,
      fun b hb z _ hz hbd hu ↦ ?_⟩
    have hm := mem_act.mpr ⟨hz, hbd, hu⟩
    exact ⟨h₆ b hb z (mem_ran.mpr ⟨_, hm⟩) hm hbd, h₇ b hb z (mem_ran.mpr ⟨_, hm⟩) hm hbd⟩

/-- A listed set which is cofinal in its index is active at all later stages. -/
private theorem active_of_cofinal {N : Ordinal.{u} → ℕ → Set Ordinal.{u}} {b : Ordinal.{u}}
    {t : Set Ordinal.{u}} (hL : listed D b t) (hne : t.Nonempty) (hc : ∀ c < b, ∃ x ∈ t, c < x) :
    ∀ d, (∀ a < d, IsStage N (Active N D a) a (N a)) → b ≤ d → Active N D d b t := by
  classical
  intro d
  induction d using WellFoundedLT.induction with
  | ind d ih =>
    intro hN hbd
    refine ⟨hL, hbd, fun s hs ↦ ?_⟩
    rcases s.eq_empty_or_nonempty with rfl | hsn
    · obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, by simp⟩
    obtain ⟨q, hq, hmax⟩ := s.exists_max_image Prod.fst hsn
    have hqd := hs q hq
    rcases le_or_gt b q.1 with hbq | hbq
    · obtain ⟨x, hx, hx0, hxs⟩ := (hN _ hqd).avoids
        (ih q.1 hqd (fun a ha ↦ hN a (ha.trans hqd)) hbq) hbq (s.filter (·.1 < q.1))
        fun p hp ↦ (Finset.mem_filter.mp hp).2
      refine ⟨x, hx, fun p hp hxp ↦ ?_⟩
      rcases (hmax p hp).lt_or_eq with hlt | he
      · exact hxs p (Finset.mem_filter.mpr ⟨hp, hlt⟩) hxp
      · exact hx0 ((hN _ hqd).anti (Nat.zero_le _) (he ▸ hxp))
    · obtain ⟨x, hx, hlt⟩ := hc _ hbq
      exact ⟨x, hx, fun p hp hxp ↦
        (((hN _ (hs p hp)).le hxp).trans (hmax p hp)).not_gt hlt⟩

/-- If each set of the system is given by a stage for the active sets, then a sequence whose range
is listed has a cluster point. -/
private theorem exists_cluster {N : Ordinal.{u} → ℕ → Set Ordinal.{u}} (hN : IsSystem N)
    {b : Ordinal.{u}} {f : ℕ → Ordinal.{u}} (hL : listed D b (Set.range f)) (hf : ∀ i, f i < b)
    (hb : IsStage N (Active N D b) b (N b)) :
    ∃ x ≤ b, ∀ n k : ℕ, ∃ i > k, f i ∈ N x n := by
  classical
  by_cases hA : Active N D b b (Set.range f)
  · refine ⟨b, le_rfl, fun n k ↦ ?_⟩
    have hm (k : ℕ) : ∃ m, n ≤ m ∧ ∀ i ≤ k, f i ∉ N b m := by
      induction k with
      | zero =>
        obtain ⟨m, hm⟩ := hb.disjoint (hf 0)
        refine ⟨max n m, le_max_left _ _, fun i hi h ↦ ?_⟩
        obtain rfl := Nat.le_zero.mp hi
        exact Set.disjoint_left.mp hm (hb.anti (le_max_right _ _) h) ((hN _).mem m)
      | succ k ih =>
        obtain ⟨m, hnm, hm⟩ := ih
        obtain ⟨m', hm'⟩ := hb.disjoint (hf (k + 1))
        refine ⟨max m m', hnm.trans (le_max_left _ _), fun i hi h ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hi with hi | rfl
        · exact hm i hi (hb.anti (le_max_left _ _) h)
        · exact Set.disjoint_left.mp hm' (hb.anti (le_max_right _ _) h) ((hN _).mem m')
    obtain ⟨m, hnm, hm⟩ := hm k
    obtain ⟨x, hx, i, rfl⟩ := hb.meets hA le_rfl m
    exact ⟨i, not_le.mp fun hi ↦ hm i hi hx, hb.anti hnm hx⟩
  · obtain ⟨s, hs, hcov⟩ : ∃ s : Finset (Ordinal.{u} × ℕ), (∀ p ∈ s, p.1 < b) ∧
        ∀ i, ∃ p ∈ s, f i ∈ N p.1 p.2 := by
      by_contra hno
      push Not at hno
      refine hA ⟨hL, le_rfl, fun s hs ↦ ?_⟩
      obtain ⟨i, hi⟩ := hno s hs
      exact ⟨_, ⟨i, rfl⟩, hi⟩
    let _ := topology N hN
    have hK : IsCompact (⋃ p ∈ s, N p.1 p.2) := s.isCompact_biUnion fun p _ ↦ hN.isCompact _ _
    obtain ⟨x, hx, hxf⟩ := hK.exists_mapClusterPt (f := Filter.atTop) (u := f)
      (Filter.tendsto_principal.mpr (Filter.Eventually.of_forall fun i ↦
        Set.mem_iUnion₂.mpr (by simpa using hcov i)))
    obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.mp hx
    refine ⟨x, ((hN _).le hxp).trans (hs p hp).le, fun n k ↦ ?_⟩
    obtain ⟨i, hki, hi⟩ := Filter.frequently_atTop'.mp
      (hxf.frequently ((hN.hasBasis x).mem_of_mem (i := n) trivial)) k
    exact ⟨i, hki, hi⟩

/-- **Diamond gives a countably compact dense system of neighbourhoods on `ω₁`.** -/
theorem exists_compactSystem_of_diamondIn (hD : DiamondIn M) :
    ∃ T ∈ M, IsDenseSystemIn M T ∧ IsCompactIn M T := by
  obtain ⟨D, hD, hDf, hDs, hDg⟩ := hD
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hord := isOrdinal_aleph1In (M := M)
  obtain ⟨o, ho⟩ : ∃ o : Ordinal.{u}, o.toZFSet = aleph1In M := ⟨_, hord.toZFSet_rank_eq⟩
  have hDF := isFunction_of_isFunc hDf
  have hDa {b z : ZFSet.{u}} (h : ZFSet.pair b z ∈ D) : z = apply D b :=
    (apply_eq_of_mem hDF h).symm
  have hDm {b : ZFSet.{u}} (hb : b ∈ aleph1In M) : ZFSet.pair b (apply D b) ∈ D :=
    pair_apply_mem hDF ((dom_eq_of_isFunc hDf).symm ▸ hb)
  have hDb {b z : ZFSet.{u}} (h : ZFSet.pair b z ∈ D) : b ∈ o.toZFSet ∧ z ⊆ b := by
    have hb := (ZFSet.pair_mem_prod.mp (hDf.1 h)).1
    exact ⟨ho ▸ hb, hDa h ▸ hDs b hb⟩
  -- the recursion
  let F := nsvFinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hF : F ∈ M := nsvFinSubsetsIn_mem (prod_mem h1 hw)
  have hR : rows M ∈ M := powersetIn_mem (prod_mem hw h1)
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 hord hR
    (show ∅ ∈ rows M from (mem_powersetIn (prod_mem hw h1)).mpr
      ⟨empty_mem M, ZFSet.empty_subset _⟩) (definable3_stageAct hw h1 hD hF (empty_mem M))
  have hTF := isFunction_of_isFunc hTf
  have hTa {a : ZFSet.{u}} (ha : a ∈ aleph1In M) : ZFSet.pair a (apply T a) ∈ T :=
    pair_apply_mem hTF ((dom_eq_of_isFunc hTf).symm ▸ ha)
  have hyr {y : ZFSet.{u}} (hy : y ∈ rows M) : y ⊆ ZFSet.prod ZFSet.omega o.toZFSet := by
    rw [ho]
    exact ((mem_powersetIn (prod_mem hw h1)).mp hy).2
  have hT_nb {a n b : ZFSet.{u}} : Nb T a n b ↔ a ∈ aleph1In M ∧ ZFSet.pair n b ∈ apply T a := by
    constructor
    · rintro ⟨r, -, har, h⟩
      exact ⟨(ZFSet.pair_mem_prod.mp (hTf.1 har)).1, (apply_eq_of_mem hTF har).symm ▸ h⟩
    · rintro ⟨ha, h⟩
      exact ⟨_, mem_ran.mpr ⟨_, hTa ha⟩, hTa ha, h⟩
  have hr_nb {d a n b : ZFSet.{u}} : Nb (restrict T d) a n b ↔ a ∈ d ∧ Nb T a n b := by
    constructor
    · rintro ⟨r, -, har, h⟩
      obtain ⟨har, had⟩ := pair_mem_restrict.mp har
      exact ⟨had, r, mem_ran.mpr ⟨_, har⟩, har, h⟩
    · rintro ⟨had, r, -, har, h⟩
      have := pair_mem_restrict.mpr ⟨har, had⟩
      exact ⟨r, mem_ran.mpr ⟨_, this⟩, this, h⟩
  have hrow {d : Ordinal.{u}} (hd : d < o) (h : ∀ n, d ∈ rowOf (apply T d.toZFSet) n) :
      sys T d = rowOf (apply T d.toZFSet) := by
    have hdo : d.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
    funext n
    ext x
    refine ⟨?_, fun hx ↦ Or.inr (hT_nb.mpr ⟨hdo, hx⟩)⟩
    rintro (rfl | hx)
    · exact h n
    · exact (hT_nb.mp hx).2
  have key (d : Ordinal.{u}) (hd : d < o) :
      IsStage (sys T) (Active (sys T) D d) d (sys T d) ∧
        ∀ n : ℕ, Nb T d.toZFSet (zfNat n) d.toZFSet := by
    induction d using WellFoundedLT.induction with
    | ind d ih =>
      have hdo : d.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
      have he (a : Ordinal.{u}) (ha : a < d) :
          sys T a = sys (restrict T d.toZFSet) a := by
        funext n
        ext x
        exact or_congr_right ((and_iff_right (Ordinal.toZFSet_mem_toZFSet_iff.mpr ha)).symm.trans
          hr_nb.symm)
      have hrr (a : Ordinal.{u}) (ha : a < d) (n : ℕ) :
          Nb (restrict T d.toZFSet) a.toZFSet (zfNat n) a.toZFSet :=
        hr_nb.mpr ⟨Ordinal.toZFSet_mem_toZFSet_iff.mpr ha, (ih a ha (ha.trans hd)).2 n⟩
      have hr (a n b : ZFSet.{u}) (h : Nb (restrict T d.toZFSet) a n b) :
          a ∈ d.toZFSet ∧ b ∈ o.toZFSet := by
        obtain ⟨had, h⟩ := hr_nb.mp h
        obtain ⟨ha, h⟩ := hT_nb.mp h
        exact ⟨had, (ZFSet.pair_mem_prod.mp (hyr (apply_mem_codomain hTf ha) h)).2⟩
      have hdM := trans h1 hdo
      have hrM := restrict_mem hT hdM
      let A := act ZFSet.omega F D d.toZFSet (restrict T d.toZFSet)
      have hA : A ∈ M := act_mem hw hF hD hdM hrM
      have hAs (b z) (h : ZFSet.pair b z ∈ A) :
          b ∈ insert d.toZFSet d.toZFSet ∧ z ⊆ d.toZFSet := by
        obtain ⟨hz, hbd, -⟩ := mem_act.mp h
        refine ⟨ZFSet.mem_insert_iff.mpr hbd.symm, fun x hx ↦ ?_⟩
        rcases hbd with hbd | rfl
        exacts [(ZFSet.isOrdinal_toZFSet d).isTransitive.mem_trans ((hDb hz).2 hx) hbd,
          (hDb hz).2 hx]
      have hdos : d.toZFSet ⊆ o.toZFSet := ho.symm ▸ hord.isTransitive _ hdo
      have hAs' (b z) (h : ZFSet.pair b z ∈ A) : b ∈ o.toZFSet ∧ z ⊆ o.toZFSet :=
        ⟨(hDb (mem_act.mp h).1).1, fun _ hx ↦ hdos ((hAs b z h).2 hx)⟩
      have hAl (b t) : listed A b t ↔ Active (sys (restrict T d.toZFSet)) D d b t := by
        have hu {z : ZFSet.{u}} (hz : z ⊆ o.toZFSet) :=
          uncovered_iff (M := M) (ho ▸ h1) hd hz hrr
        have hFo : F = nsvFinSubsetsIn M (ZFSet.prod o.toZFSet ZFSet.omega) := by rw [ho]
        rw [← hFo] at hu
        constructor
        · rintro ⟨z, hz, rfl⟩
          obtain ⟨hzD, hbd, hzu⟩ := mem_act.mp hz
          exact ⟨⟨z, hzD, rfl⟩, mem_or_eq.mp hbd, (hu (hAs' _ _ hz).2).mp hzu⟩
        · rintro ⟨⟨z, hz, rfl⟩, hbd, h⟩
          have hbd' := mem_or_eq.mpr hbd
          have hzo : z ⊆ o.toZFSet := fun x hx ↦ (ZFSet.isOrdinal_toZFSet o).isTransitive.mem_trans
            ((hDb hz).2 hx) (hDb hz).1
          exact ⟨z, mem_act.mpr ⟨hz, hbd', (hu hzo).mpr h⟩, rfl⟩
      have hiff {y : ZFSet.{u}} (hy : y ∈ rows M) := stageIn_iff (M := M) (y := y) (ho ▸ h1) hd
        hAs' (hyr hy) (fun a n b h ↦ (hr a n b h).2) hrr
      rw [ho] at hiff
      obtain ⟨y, hy, hys⟩ := exists_row_of_uncovered (M := M) ho hd hA hAs
        (fun b z z' h h' ↦ (hDa (mem_act.mp h).1).trans (hDa (mem_act.mp h').1).symm) hrM
        (fun b t hb ↦ ((hAl b t).mp hb).2.2) hr hrr fun a ha ↦ by
          have h := (ih a ha (ha.trans hd)).1.congr (N' := sys (restrict T d.toZFSet))
            fun b hb ↦ he b (hb.trans ha)
          rw [he a ha] at h
          exact h.isRow
      have hst := (hiff (apply_mem_codomain hTf hdo)).mp (stageAct_iff.mp
        (hTs _ hdo ⟨y, hy, stageAct_iff.mpr ((hiff hy).mpr hys)⟩))
      refine ⟨?_, fun n ↦ hT_nb.mpr ⟨hdo, hst.mem n⟩⟩
      rw [hrow hd hst.mem]
      have hst' := hst.congr (N' := sys T) fun a ha ↦ (he a ha).symm
      have hact {b t} (h : Active (sys T) D d b t) : listed A b t := by
        refine (hAl b t).mpr ⟨h.1, h.2.1, fun s hs ↦ ?_⟩
        obtain ⟨x, hx, hxs⟩ := h.2.2 s hs
        exact ⟨x, hx, fun p hp ↦ he _ (hs p hp) ▸ hxs p hp⟩
      exact ⟨hst'.mem, hst'.le, hst'.anti, hst'.disjoint, hst'.sdiff,
        fun h ↦ hst'.meets (hact h), fun h ↦ hst'.avoids (hact h)⟩
  have hself (a : ZFSet.{u}) (ha : a ∈ aleph1In M) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) :
      Nb T a n a := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
    exact (key a hao).2 n
  have hsys : IsSystem (sys T) := isSystem_sys (d := o)
    (fun a n b h ↦ ho ▸ (hT_nb.mp h).1) fun a ha ↦ (key a ha).1.isRow
  refine ⟨T, hT, ⟨hTf, hself, hsys, fun Y hY hYs hYc ↦ ?_⟩, fun f hf hff ↦ ?_⟩
  · obtain ⟨hL, hLc⟩ := isClubIn_limitPoints hY hYs hYc
    obtain ⟨b, hbS, hbL⟩ := (hDg Y ((mem_powersetIn h1).mpr ⟨hY, hYs⟩)).2 _ hL hLc
    obtain ⟨hb, hbY⟩ := ZFSet.mem_sep.mp hbS
    obtain ⟨-, hbl, hbc⟩ := ZFSet.mem_sep.mp hbL
    refine ⟨b, hb, fun a ha hba n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ hb)
    obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
    have hcof (c : Ordinal.{u}) (hc : c < b) :
        ∃ x ∈ {x : Ordinal.{u} | x.toZFSet ∈ apply D b.toZFSet}, c < x := by
      obtain ⟨x, hx, hcx, hxb⟩ := hbc _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hc)
      obtain ⟨x, -, rfl⟩ := exists_toZFSet_eq hxb
      exact ⟨x, hbY ▸ ZFSet.mem_inter.mpr ⟨hx, hxb⟩, Ordinal.toZFSet_mem_toZFSet_iff.mp hcx⟩
    have hba' := (Ordinal.toZFSet_mem_toZFSet_iff.mp hba).le
    obtain ⟨x₀, hx₀, -⟩ := hcof 0 (pos_iff_ne_zero.mpr fun h ↦ hbl.2.1 (by
      rw [h, Ordinal.toZFSet_zero]))
    obtain ⟨x, hxa, hx⟩ := (key a hao).1.meets (active_of_cofinal ⟨_, hDm hb, rfl⟩ ⟨x₀, hx₀⟩
      hcof a (fun c hc ↦ (key c (hc.trans hao)).1) hba') hba' n
    refine ⟨x.toZFSet, (ZFSet.mem_inter.mp (hbY ▸ hx : x.toZFSet ∈ Y ∩ b.toZFSet)).1, ?_⟩
    exact hxa.elim (fun h ↦ h ▸ hself _ ha _ hn) id
  · -- the range is listed
    have hfF := isFunction_of_isFunc hff
    have hrs : ran f ⊆ aleph1In M := fun b hb ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp hb
      exact (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
    have hrc : IsCountableIn M (ran f) := isCountableIn_of_hasInjectionIn (ran_mem hf) hw
      (hasInjectionIn_ran_of_func hw hf hff) isCountableIn_omega
    obtain ⟨γ, hγ, hγr⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hf) hrs hrc
    obtain ⟨hL, hLc⟩ := IndependentSplitting.isClubIn_above hγ
    obtain ⟨b, hbS, hbL⟩ := (hDg _ ((mem_powersetIn h1).mpr ⟨ran_mem hf, hrs⟩)).2 _ hL hLc
    obtain ⟨hb, hbf⟩ := ZFSet.mem_sep.mp hbS
    obtain ⟨-, hγb⟩ := ZFSet.mem_sep.mp hbL
    have hrb {x : ZFSet.{u}} (hx : x ∈ ran f) : x ∈ b :=
      (hord.mem hb).isTransitive.mem_trans (hγr x hx) hγb
    obtain ⟨b, hbo, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ hb)
    have hval (i : ℕ) : ∃ x : Ordinal.{u}, ZFSet.pair (zfNat i) x.toZFSet ∈ f := by
      have hi := pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)
      obtain ⟨x, -, hx⟩ := exists_toZFSet_eq (ho.symm ▸ hrs (mem_ran.mpr ⟨_, hi⟩))
      exact ⟨x, hx.symm ▸ hi⟩
    choose g hg using hval
    have hgb (i : ℕ) : g i < b :=
      Ordinal.toZFSet_mem_toZFSet_iff.mp (hrb (mem_ran.mpr ⟨_, hg i⟩))
    have hgr : Set.range g = {x : Ordinal.{u} | x.toZFSet ∈ apply D b.toZFSet} := by
      ext x
      constructor
      · rintro ⟨i, rfl⟩
        exact hbf.symm ▸ ZFSet.mem_inter.mpr ⟨mem_ran.mpr ⟨_, hg i⟩,
          Ordinal.toZFSet_mem_toZFSet_iff.mpr (hgb i)⟩
      · intro hx
        obtain ⟨i, hi⟩ := mem_ran.mp (ZFSet.mem_inter.mp (hbf ▸ hx :
          x.toZFSet ∈ ran f ∩ b.toZFSet)).1
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
        exact ⟨i, Ordinal.toZFSet_injective (hfF.2 _ _ _ (hg i) hi)⟩
    obtain ⟨x, hxb, hx⟩ := exists_cluster hsys ⟨_, hDm hb, hgr⟩ hgb (key b hbo).1
    have hxo : x.toZFSet ∈ aleph1In M :=
      ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr (hxb.trans_lt hbo)
    refine ⟨_, hxo, fun n hn k hk ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i, hki, hi⟩ := hx n k
    exact ⟨_, zfNat_mem_omega i, zfNat_mem_iff.mpr hki, _, hg i,
      hi.elim (fun h ↦ h ▸ hself _ hxo _ hn) id⟩

end TopologyByExample.Forcing.SubOstaszewski
