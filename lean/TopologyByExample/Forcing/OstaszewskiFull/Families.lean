/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.OstaszewskiFull.Row
import all TopologyByExample.Forcing.OstaszewskiFull.Row
import all TopologyByExample.Forcing.SubOstaszewski.Internal

/-!
# Systems which treat countably many families at each stage

Let a set of families of finite sets of countable ordinals be given, and at each stage a countable
set of indices of families to be treated, which grows with the stages. There is a system of
neighbourhoods such that every treated family which at some stage is not met by finitely many
earlier sets has members in all neighbourhoods of all later points.

The rows of the system are chosen by recursion such that at each stage all active families have
members in all sets of the row, and stay active.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem TreePoset PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L J R C : ZFSet.{u}}

/-- The requirements on the row `y` at `d` for the families whose indices are related to `d`. -/
private def StageRel (w κ L C J R d r y : ZFSet.{u}) : Prop :=
  StageIn w κ ∅ C d r y ∧ ∀ b ∈ J, ZFSet.pair d b ∈ R → ActIn w L C b d r →
    (∀ n ∈ w, ∃ F ∈ ran L, InList L b d F ∧ ∀ x ∈ F, ZFSet.pair n x ∈ y) ∧
    ∀ s ∈ C, Below s d w → ∃ F ∈ ran L, InList L b d F ∧
      ∀ x ∈ F, (∀ n ∈ w, ZFSet.pair n x ∉ y) ∧ ¬ Covered r s d w x

/-- The requirements are definable. -/
private theorem definable3_stageRel {w κ : ZFSet.{u}} (hw : w ∈ M) (hκ : κ ∈ M) (hL : L ∈ M)
    (hC : C ∈ M) (hJ : J ∈ M) (hR : R ∈ M) : Definable3 M (StageRel w κ L C J R) := by
  refine (definable3_stageIn hw hκ (empty_mem M) hC).and ?_
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ b ∈ ρ 7, ZFSet.pair (ρ 0) b ∈ ρ 8 →
      (∀ s ∈ ρ 6, Below s (ρ 0) (ρ 3) → ∃ F ∈ ran (ρ 5), InList (ρ 5) b (ρ 0) F ∧
        ∀ x ∈ F, ¬ Covered (ρ 1) s (ρ 0) (ρ 3) x) →
      (∀ n ∈ ρ 3, ∃ F ∈ ran (ρ 5), InList (ρ 5) b (ρ 0) F ∧ ∀ x ∈ F, ZFSet.pair n x ∈ ρ 2) ∧
      ∀ s ∈ ρ 6, Below s (ρ 0) (ρ 3) → ∃ F ∈ ran (ρ 5), InList (ρ 5) b (ρ 0) F ∧
        ∀ x ∈ F, (∀ n ∈ ρ 3, ZFSet.pair n x ∉ ρ 2) ∧ ¬ Covered (ρ 1) s (ρ 0) (ρ 3) x) :=
    .ball 7 ((PureDelta0.pair_mem 1 0 9).imp
      ((PureDelta0.ball 7 ((delta0_below 0 2 5).imp (.bex_ran 7 ((delta0_inList 8 2 3 0).and
        (.ball 0 (delta0_covered 5 2 4 7 0).not))))).imp
      ((PureDelta0.ball 4 (.bex_ran 7 ((delta0_inList 8 2 3 0).and
        (.ball 0 (PureDelta0.pair_mem 2 0 6))))).and
      (.ball 7 ((delta0_below 0 2 5).imp (.bex_ran 7 ((delta0_inList 8 2 3 0).and
        (.ball 0 ((PureDelta0.ball 7 (PureDelta0.pair_mem 0 1 7).not).and
          (delta0_covered 5 2 4 7 0).not)))))))))
  exact (h.toDefinable3 (M := M) [w, κ, L, C, J, R]
    (by simp [hw, hκ, hL, hC, hJ, hR])).of_iff fun _ _ ↦ Iff.rfl

/-- A row exists at each stage. -/
private theorem exists_row_rel {o d : Ordinal.{u}} {r : ZFSet.{u}} (ho : o.toZFSet = aleph1In M)
    (hd : d < o) (hL : L ∈ M) (hLf : ∀ b F, ZFSet.pair b F ∈ L → {x | x ∈ F}.Finite)
    (hJ : J ∈ M) (hR : R ∈ M)
    (hRc : IsCountableIn M (ZFSet.sep (fun b ↦ ZFSet.pair d.toZFSet b ∈ R) J))
    (hRw : ∀ b, ZFSet.pair d.toZFSet b ∈ R → ZFSet.omega ⊆ d.toZFSet) (hrM : r ∈ M)
    (hr : ∀ a n b, Nb r a n b → a ∈ d.toZFSet ∧ b ∈ o.toZFSet)
    (hrr : ∀ a < d, ∀ n : ℕ, Nb r a.toZFSet (zfNat n) a.toZFSet)
    (h : ∀ a < d, IsRow (sys r) a) :
    ∃ y ∈ rows M, StageRel ZFSet.omega o.toZFSet L
      (nsvFinSubsetsIn M (ZFSet.prod o.toZFSet ZFSet.omega)) J R d.toZFSet r y := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : o.toZFSet ∈ M := ho ▸ aleph1In_mem
  have hdM : d.toZFSet ∈ M := trans h1 (Ordinal.toZFSet_mem_toZFSet_iff.mpr hd)
  let I := ZFSet.sep (fun b ↦ ZFSet.pair d.toZFSet b ∈ R) J
  have hI : I ∈ M := sep_mem_of_definable (by zfdef) hJ
  rcases (isCountableIn_iff_empty_or_surj hI).mp hRc with hI0 | ⟨e, he, hef, hes⟩
  · obtain ⟨y, hy, hys, -⟩ := exists_row_fam ho hd (L := ∅) (empty_mem M)
      (fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim) hrM hr hrr h
    exact ⟨y, hy, hys, fun b hb hbR ↦
      (ZFSet.notMem_empty b (hI0 ▸ ZFSet.mem_sep.mpr ⟨hb, hbR⟩)).elim⟩
  have heF := isFunction_of_isFunc hef
  have hrL := ran_mem hL
  let L' := ZFSet.pairSep (fun n F ↦ ∃ b ∈ J, ZFSet.pair n b ∈ e ∧ ZFSet.pair b F ∈ L)
    ZFSet.omega (ran L)
  have hL' : L' ∈ M := pairSep_mem (by zfdef) hw hrL
  have hLm {n b F : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hb : b ∈ J) (hnb : ZFSet.pair n b ∈ e) :
      ZFSet.pair n F ∈ L' ↔ ZFSet.pair b F ∈ L := by
    constructor
    · intro h
      obtain ⟨n', -, F', -, hp, b', -, hnb', h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact heF.2 _ _ _ hnb' hnb ▸ h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨n, hn, F, mem_ran.mpr ⟨_, h⟩, rfl, b, hb, hnb, h⟩
  obtain ⟨y, hy, hys, hyr⟩ := exists_row_fam ho hd hL' (fun n F h ↦ by
    obtain ⟨_, -, F', -, hp, b, -, -, h⟩ := ZFSet.mem_pairSep.mp h
    exact (ZFSet.pair_inj.mp hp).2 ▸ hLf _ _ h) hrM hr hrr h
  refine ⟨y, hy, hys, fun b hb hbR hact ↦ ?_⟩
  obtain ⟨n, hn, hnb⟩ := hes b (ZFSet.mem_sep.mpr ⟨hb, hbR⟩)
  have hnd := hRw b hbR hn
  have hin {F : ZFSet.{u}} : InList L' n d.toZFSet F ↔ InList L b d.toZFSet F :=
    and_congr_left fun _ ↦ hLm hn hb hnb
  obtain ⟨h1, h2⟩ := hyr n (Ordinal.toZFSet_subset_toZFSet_iff.mpr hd.le hnd) (.inl hnd)
    fun s hs hsd ↦ by
      obtain ⟨F, -, hF, h⟩ := hact s hs hsd
      exact ⟨F, mem_ran.mpr ⟨_, (hin.mpr hF).1⟩, hin.mpr hF, h⟩
  refine ⟨fun m hm ↦ ?_, fun s hs hsd ↦ ?_⟩
  · obtain ⟨F, -, hF, h⟩ := h1 m hm
    exact ⟨F, mem_ran.mpr ⟨_, (hin.mp hF).1⟩, hin.mp hF, h⟩
  · obtain ⟨F, -, hF, h⟩ := h2 s hs hsd
    exact ⟨F, mem_ran.mpr ⟨_, (hin.mp hF).1⟩, hin.mp hF, h⟩

/-- The conditions on a row concern only the sets attached to points up to `a`. -/
private theorem isRow_congr {N N' : Ordinal.{u} → ℕ → Set Ordinal.{u}} {a : Ordinal.{u}}
    (h : IsRow N a) (hN : ∀ b ≤ a, N b = N' b) : IsRow N' a := by
  have h' : IsStage N (fun _ _ ↦ False) a (N' a) := hN a le_rfl ▸
    ⟨h.mem, h.le, h.anti, h.disjoint, h.sdiff, False.elim, False.elim⟩
  exact (h'.congr fun b hb ↦ hN b hb.le).isRow

/-- **Systems for given families.** Let `L` list families of finite sets with indices in `J`, and
let `R` relate each infinite countable ordinal to countably many indices, and to all indices of
smaller ordinals. There is a system in which each family with an index at `d`, not met by finitely
many sets below `d`, has members in all neighbourhoods of the points from `d` on. -/
theorem exists_system (hL : L ∈ M) (hLs : L ⊆ ZFSet.prod J (finSets M)) (hJ : J ∈ M)
    (hR' : R ∈ M) (hRc : ∀ d ∈ aleph1In M,
      IsCountableIn M (ZFSet.sep (fun b ↦ ZFSet.pair d b ∈ R) J))
    (hRw : ∀ d b, ZFSet.pair d b ∈ R → ZFSet.omega ⊆ d)
    (hRm : ∀ d ∈ aleph1In M, ∀ d' ∈ aleph1In M, (d ∈ d' ∨ d = d') → ∀ b,
      ZFSet.pair d b ∈ R → ZFSet.pair d' b ∈ R) :
    ∃ T ∈ M, (IsFullIn M T → IsDenseSystemIn M T) ∧
      ∀ b ∈ J, ∀ d ∈ aleph1In M, ZFSet.pair d b ∈ R →
        (∀ s ∈ codes M, Below s d ZFSet.omega →
          ∃ F, ZFSet.pair b F ∈ L ∧ F ⊆ d ∧ Miss M T s F) →
        ∀ a ∈ aleph1In M, (d ∈ a ∨ d = a) → ∀ n ∈ ZFSet.omega.{u},
          ∃ F, ZFSet.pair b F ∈ L ∧ Near T a n F := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hord := isOrdinal_aleph1In (M := M)
  obtain ⟨o, ho⟩ : ∃ o : Ordinal.{u}, o.toZFSet = aleph1In M := ⟨_, hord.toZFSet_rank_eq⟩
  -- the recursion
  let F := nsvFinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hF : F ∈ M := nsvFinSubsetsIn_mem (prod_mem h1 hw)
  have hFc : F = codes M := by
    ext s
    rw [mem_nsvFinSubsetsIn (prod_mem h1 hw), codes, mem_b3FinSubsetsIn (prod_mem h1 hw)]
  have hR : rows M ∈ M := powersetIn_mem (prod_mem hw h1)
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 hord hR
    (show ∅ ∈ rows M from (mem_powersetIn (prod_mem hw h1)).mpr
      ⟨empty_mem M, ZFSet.empty_subset _⟩) (definable3_stageRel hw h1 hL hF hJ hR')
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
      IsRow (sys T) d ∧ (∀ n : ℕ, Nb T d.toZFSet (zfNat n) d.toZFSet) ∧
        StageRel ZFSet.omega (aleph1In M) L F J R d.toZFSet (restrict T d.toZFSet)
          (apply T d.toZFSet) := by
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
        hr_nb.mpr ⟨Ordinal.toZFSet_mem_toZFSet_iff.mpr ha, (ih a ha (ha.trans hd)).2.1 n⟩
      have hr (a n b : ZFSet.{u}) (h : Nb (restrict T d.toZFSet) a n b) :
          a ∈ d.toZFSet ∧ b ∈ o.toZFSet := by
        obtain ⟨had, h⟩ := hr_nb.mp h
        obtain ⟨ha, h⟩ := hT_nb.mp h
        exact ⟨had, (ZFSet.pair_mem_prod.mp (hyr (apply_mem_codomain hTf ha) h)).2⟩
      have hrM := restrict_mem hT (trans h1 hdo)
      obtain ⟨y, hy, hys⟩ := exists_row_rel (M := M) ho hd hL
        (fun b F h ↦ (mem_finSets.mp (ZFSet.pair_mem_prod.mp (hLs h)).2).2) hJ hR' (hRc _ hdo)
        (hRw _) hrM hr hrr
        fun a ha ↦ isRow_congr (ih a ha (ha.trans hd)).1 fun b hb ↦ he b (hb.trans_lt ha)
      rw [ho] at hys
      have hst := hTs _ hdo ⟨y, hy, hys⟩
      have hst' := (stageIn_iff (M := M) (H := ∅) (ho ▸ h1) hd
        (fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim) (hyr (apply_mem_codomain hTf hdo))
        (fun a n b h ↦ (hr a n b h).2) hrr).mp (ho.symm ▸ hst.1)
      refine ⟨?_, fun n ↦ hT_nb.mpr ⟨hdo, hst'.mem n⟩, hst⟩
      rw [← hrow hd hst'.mem] at hst'
      exact (hst'.congr fun a ha ↦ (he a ha).symm).isRow
  have hself (a : ZFSet.{u}) (ha : a ∈ aleph1In M) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) :
      Nb T a n a := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
    exact (key a hao).2.1 n
  have hsys : IsSystem (sys T) := isSystem_sys (d := o)
    (fun a n b h ↦ ho ▸ (hT_nb.mp h).1) fun a ha ↦ (key a ha).1
  have hcovd {s d x : ZFSet.{u}} (hs : Below s d ZFSet.omega) (hd : d ∈ aleph1In M) :
      Covered (restrict T d) s d ZFSet.omega x ↔ Cov M T s x := by
    constructor
    · rintro ⟨a, ha, k, hk, p, hp, rfl, h⟩
      exact ⟨a, hord.isTransitive.mem_trans ha hd, k, hk, hp, (hr_nb.mp h).2⟩
    · rintro ⟨a, -, k, hk, hp, h⟩
      obtain ⟨a', ha', k', -, he⟩ := hs _ hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨a, ha', k, hk, _, hp, rfl, hr_nb.mpr ⟨ha', h⟩⟩
  -- active families stay active
  have hact {b : ZFSet.{u}} {d₀ : Ordinal.{u}} (hbJ : b ∈ J) (hbd : ZFSet.pair d₀.toZFSet b ∈ R)
      (h₀ : ActIn ZFSet.omega L F b d₀.toZFSet (restrict T d₀.toZFSet)) (d : Ordinal.{u})
      (hd₀ : d₀ ≤ d) (hd : d < o) :
      ActIn ZFSet.omega L F b d.toZFSet (restrict T d.toZFSet) := by
    induction d using WellFoundedLT.induction with
    | ind d ih =>
      have hdo : d.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
      have hd₀o : d₀.toZFSet ∈ aleph1In M :=
        ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr (hd₀.trans_lt hd)
      have hsub {a : Ordinal.{u}} (ha : a ≤ d) : a.toZFSet ⊆ d.toZFSet :=
        Ordinal.toZFSet_subset_toZFSet_iff.mpr ha
      intro s hs hsd
      obtain ⟨t, ht⟩ := exists_decode (prod_mem h1 hw) hs
      have hsm {p : ZFSet.{u}} (hp : p ∈ s) : ∃ q ∈ t, q.1 < d ∧
          p = ZFSet.pair q.1.toZFSet (zfNat q.2) := by
        obtain ⟨a, ha, k, hk, rfl⟩ := hsd p hp
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨a, had, rfl⟩ := exists_toZFSet_eq ha
        exact ⟨(a, k), (ht _ _).mp hp, had, rfl⟩
      by_cases hlow : Below s d₀.toZFSet ZFSet.omega
      · obtain ⟨G, hG, hbG, h⟩ := h₀ s hs hlow
        exact ⟨G, hG, ⟨hbG.1, hbG.2.trans (hsub hd₀)⟩, fun x hx hc ↦
          h x hx ((hcovd hlow hd₀o).mpr ((hcovd hsd hdo).mp hc))⟩
      have hne : t.Nonempty := by
        by_contra hne
        rw [Finset.not_nonempty_iff_eq_empty] at hne
        exact hlow fun p hp ↦ by
          obtain ⟨q, hq, -⟩ := hsm hp
          simp [hne] at hq
      obtain ⟨q, hq, hmax⟩ := t.exists_max_image Prod.fst hne
      have hqd : q.1 < d := by
        obtain ⟨q', hq', hlt, he⟩ := hsm ((ht q.1 q.2).mpr hq)
        exact Ordinal.toZFSet_injective (ZFSet.pair_inj.mp he).1 ▸ hlt
      have hqd₀ : d₀ ≤ q.1 := by
        by_contra! hlt
        refine hlow fun p hp ↦ ?_
        obtain ⟨q', hq', -, rfl⟩ := hsm hp
        exact ⟨_, Ordinal.toZFSet_mem_toZFSet_iff.mpr ((hmax q' hq').trans_lt hlt), _,
          zfNat_mem_omega _, rfl⟩
      have hqo := hqd.trans hd
      have hqo' : q.1.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hqo
      obtain ⟨s', hs', hsd', hst'⟩ := exists_code (M := M) (ho.symm ▸ h1) hqo.le
        (t.filter (·.1 < q.1)) fun p hp ↦ (Finset.mem_filter.mp hp).2
      obtain ⟨G, hG, hbG, h⟩ := ((key q.1 hqo).2.2.2 b hbJ
        (hRm _ hd₀o _ hqo' (mem_or_eq.mpr hqd₀) _ hbd) (ih q.1 hqd hqd₀ hqo)).2 s'
        (by rwa [ho] at hs') hsd'
      refine ⟨G, hG, ⟨hbG.1, hbG.2.trans (hsub hqd.le)⟩, fun x hx hc ↦ ?_⟩
      obtain ⟨a, ha, k, hk, p, hp, rfl, hax⟩ := hc
      obtain ⟨q', hq', -, he⟩ := hsm hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hax := (hr_nb.mp hax).2
      rcases (hmax q' hq').lt_or_eq with hlt | he
      · have hlt' := Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
        exact (h x hx).2 ⟨_, hlt', _, hk, _, (hst' _ _).mpr (Finset.mem_filter.mpr ⟨hq', hlt⟩),
          rfl, hr_nb.mpr ⟨hlt', hax⟩⟩
      · exact (h x hx).1 _ hk (he ▸ (hT_nb.mp hax).2)
  refine ⟨T, hT, fun hfull ↦ ⟨hTf, hself, hsys, hfull.isDenseIn fun a ha n hn b hab ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
    obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (ZFSet.pair_mem_prod.mp
      (hyr (apply_mem_codomain hTf ha) (hT_nb.mp hab).2)).2
    exact (mem_or_eq.mpr ((hsys a).le (n := n) (.inr hab))).symm⟩, fun b hb d hd hdb h a ha hda
      n hn ↦ ?_⟩
  have h₀ : ActIn ZFSet.omega L F b d (restrict T d) := fun s hs hsd ↦ by
    obtain ⟨G, hG, hGd, hsG⟩ := h s (hFc ▸ hs) hsd
    exact ⟨G, mem_ran.mpr ⟨_, hG⟩, ⟨hG, hGd⟩, fun x hx hc ↦ hsG x hx ((hcovd hsd hd).mp hc)⟩
  have hdR := hRm d hd a ha hda b hdb
  obtain ⟨d, -, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ hd)
  obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
  obtain ⟨G, -, hG, h⟩ := ((key a hao).2.2.2 _ hb hdR
    (hact hb hdb h₀ a (mem_or_eq.mp hda) hao)).1 n hn
  exact ⟨G, hG.1, fun x hx ↦ hT_nb.mpr ⟨ha, h x hx⟩⟩

end TopologyByExample.Forcing.SubOstaszewski
