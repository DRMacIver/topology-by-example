/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.OstaszewskiFull.Basic
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.OstaszewskiFull.Row
import all TopologyByExample.Forcing.SubOstaszewski.Internal

/-!
# A full system of neighbourhoods from diamond

Let `f` be a map of `ω₁` onto the finite subsets of `ω₁`. A diamond sequence `D` gives the list of
the families `f[D b]`. The rows of the system are chosen by recursion such that at each stage all
active families of the list have members in all sets of the row, and stay active. If no finitely
many sets of the system meet all members of a family, then this holds up to `b` for the subsets of
`b` with indices below `b`, for all `b` in a closed unbounded set. The list guesses the family at
such an ordinal, so that all later points are limits of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel NeighbourhoodSystem TreePoset PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T Y b d f s w : ZFSet.{u}}

/-- The conditions on a row concern only the sets attached to points up to `a`. -/
private theorem isRow_congr {N N' : Ordinal.{u} → ℕ → Set Ordinal.{u}} {a : Ordinal.{u}}
    (h : IsRow N a) (hN : ∀ b ≤ a, N b = N' b) : IsRow N' a := by
  have h' : IsStage N (fun _ _ ↦ False) a (N' a) := hN a le_rfl ▸
    ⟨h.mem, h.le, h.anti, h.disjoint, h.sdiff, False.elim, False.elim⟩
  exact (h'.congr fun b hb ↦ hN b hb.le).isRow

/-- All members of the finite set `s` of indices are bounded in a limit ordinal. -/
private theorem exists_below (hs : s ∈ codes M) (hsb : Below s d ZFSet.omega) (hd0 : d ≠ ∅)
    {C : ZFSet.{u}} (ho : ZFSet.IsOrdinal d) (hd : d ∈ aleph1In M)
    (h : ∀ β ∈ d, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ d) : ∃ γ ∈ C, γ ∈ d ∧ Below s γ ZFSet.omega := by
  have hWo := isOrdinal_aleph1In (M := M)
  have hdd {β : ZFSet.{u}} (hβ : β ∈ d) := hWo.isTransitive.mem_trans hβ hd
  obtain ⟨t, ht⟩ := exists_decode (prod_mem aleph1In_mem omega_mem) (M := M) (z := s) (by
    rw [mem_nsvFinSubsetsIn (prod_mem aleph1In_mem omega_mem), ← mem_b3FinSubsetsIn
      (prod_mem aleph1In_mem omega_mem)]
    exact hs)
  have hmem {p : ZFSet.{u}} (hp : p ∈ s) : ∃ q ∈ t, q.1.toZFSet ∈ d ∧
      p = ZFSet.pair q.1.toZFSet (zfNat q.2) := by
    obtain ⟨a, ha, k, hk, rfl⟩ := hsb p hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    have he := (ho.mem ha).toZFSet_rank_eq
    rw [← he] at hp ha ⊢
    exact ⟨(a.rank, k), (ht _ _).mp hp, ha, rfl⟩
  rcases t.eq_empty_or_nonempty with rfl | hne
  · obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty d).resolve_left hd0
    obtain ⟨γ, hγ, -, hγd⟩ := h β hβ
    exact ⟨γ, hγ, hγd, fun p hp ↦ by simpa using hmem hp⟩
  obtain ⟨q, hq, hmax⟩ := t.exists_max_image Prod.fst hne
  have hqd : q.1.toZFSet ∈ d := by
    obtain ⟨a, ha, k, -, he⟩ := hsb _ ((ht q.1 q.2).mpr hq)
    exact (ZFSet.pair_inj.mp he).1 ▸ ha
  obtain ⟨γ, hγ, hqγ, hγd⟩ := h _ hqd
  refine ⟨γ, hγ, hγd, fun p hp ↦ ?_⟩
  obtain ⟨q', hq', -, rfl⟩ := hmem hp
  refine ⟨_, ?_, _, zfNat_mem_omega q'.2, rfl⟩
  rcases (hmax q' hq').lt_or_eq with hlt | he
  · exact (ho.mem hγd).isTransitive.mem_trans (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt) hqγ
  · exact he ▸ hqγ

/-- The ordinals `b` such that no finitely many sets below `b` meet all members of `Y` which are
subsets of `b` with an index below `b`. -/
private theorem isClubIn_reflect (hT : T ∈ M) (hf : f ∈ M)
    (hff : IsSurjection (aleph1In M) (finSets M) f) (hY : Y ∈ M) (hYs : Y ⊆ finSets M)
    (hYu : Unbdd M T Y) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ b ∈ C, ∀ s ∈ codes M, Below s b ZFSet.omega →
      ∃ F ∈ Y, F ⊆ b ∧ (∃ x ∈ b, ZFSet.pair x F ∈ f) ∧ Miss M T s F := by
  have h1 := aleph1In_mem (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hc := codes_mem (N := M)
  have hms := definable_miss hT
  have hWo := isOrdinal_aleph1In (M := M)
  let P (b : ZFSet.{u}) := ∀ s ∈ codes M, Below s b ZFSet.omega →
    ∃ F ∈ Y, F ⊆ b ∧ (∃ x ∈ b, ZFSet.pair x F ∈ f) ∧ Miss M T s F
  refine ⟨ZFSet.sep P (aleph1In M), sep_mem_of_definable (by unfold P Below; zfdef [hms]) h1,
    ⟨ZFSet.sep_subset, fun α hα ↦ ?_,
      fun α hα hα0 h ↦ ZFSet.mem_sep.mpr ⟨hα, fun s hs hsb ↦ ?_⟩⟩,
    fun b hb ↦ (ZFSet.mem_sep.mp hb).2⟩
  · obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M) [codes M, T, Y, f, α, finSets M]
      (by simp [hc, hT, hY, hf, trans h1 hα, finSets_mem])
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
    obtain ⟨hCK, hTK, hYK, hfK, hαK, hSK⟩ := hk
    have h1K := hK.aleph1 hCK
    have hwK := hK.omega_mem hCK
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hK.height_mem, fun s hs hsb ↦ ?_⟩, mem_height hαK hα⟩
    have hsK : s ∈ K := hK.finite_mem hCK (mem_codes.mp hs).2 fun p hp ↦ by
      obtain ⟨a, ha, k, hk, rfl⟩ := hsb p hp
      exact hK.pair (ZFSet.mem_inter.mp ha).1 (hK.countable_subset hwK isCountableIn_omega hk)
    obtain ⟨F, hFK, hF, hsF⟩ := hK.witness hYK (P := Miss M T s)
      (PureDelta0.ball 0 (delta0_cov 2 3 4 0 5).not) [aleph1In M, T, s, ZFSet.omega]
      (by simp [h1K, hTK, hsK, hwK]) (fun _ _ ↦ Iff.rfl) (hYu s hs)
    obtain ⟨x, hxK, hx, hxF⟩ := hK.witness h1K (P := fun x ↦ ZFSet.pair x F ∈ f)
      (PureDelta0.pair_mem 0 1 2) [F, f] (by simp [hFK, hfK]) (fun _ _ ↦ Iff.rfl)
      (hff.2 F (hYs hF))
    have hFm := mem_finSets.mp (hYs hF)
    have hFc := CccPrecaliber.isCountableIn_of_finite (trans finSets_mem (hYs hF)) hFm.2
    exact ⟨F, hF, fun y hy ↦ mem_height (hK.countable_subset hFK hFc hy) (hFm.1 hy),
      ⟨x, mem_height hxK hx, hxF⟩, hsF⟩
  · have hαo := hWo.mem hα
    obtain ⟨γ, hγ, hγα, hsγ⟩ := exists_below hs hsb hα0 hαo hα h
    obtain ⟨F, hF, hFγ, ⟨x, hx, hxF⟩, hsF⟩ := (ZFSet.mem_sep.mp hγ).2 s hs hsγ
    have hγs := hαo.isTransitive _ hγα
    exact ⟨F, hF, hFγ.trans hγs, ⟨x, hγs hx, hxF⟩, hsF⟩

/-- The list of the families of finite sets which a list of sets of countable ordinals gives under
a map of `ω₁` onto the finite sets. -/
private theorem exists_list {D : ZFSet.{u}} (hD : D ∈ M)
    (hDf : ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) D) :
    ∃ f ∈ M, IsSurjection (aleph1In M) (finSets M) f ∧ ∃ L ∈ M,
      L ⊆ ZFSet.prod (aleph1In M) (finSets M) ∧ ∀ {b F}, b ∈ aleph1In M →
        (ZFSet.pair b F ∈ L ↔ F ∈ finSets M ∧ ∃ x ∈ apply D b, ZFSet.pair x F ∈ f) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hDF := isFunction_of_isFunc hDf
  have hDm {b : ZFSet.{u}} (hb : b ∈ aleph1In M) : ZFSet.pair b (apply D b) ∈ D :=
    pair_apply_mem hDF ((dom_eq_of_isFunc hDf).symm ▸ hb)
  obtain ⟨f, hf, hff⟩ : HasSurjectionIn M (aleph1In M) (finSets M) :=
    hasSurjectionIn_of_hasInjectionIn finSets_mem h1
      (mem_finSets.mpr ⟨ZFSet.empty_subset _, by simp⟩)
      (b3_hasInjectionIn_finSubsetsIn h1 h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (hasInjectionIn_refl h1))
  have hrD := ran_mem hD
  have hS := finSets_mem (N := M)
  refine ⟨f, hf, hff, ZFSet.sep (fun p ↦ ∃ b ∈ aleph1In M, ∃ F ∈ finSets M, p = ZFSet.pair b F ∧
    ∃ z ∈ ran D, ZFSet.pair b z ∈ D ∧ ∃ x ∈ z, ZFSet.pair x F ∈ f)
    (ZFSet.prod (aleph1In M) (finSets M)), sep_mem_of_definable (by zfdef) (prod_mem h1 hS),
    ZFSet.sep_subset, fun {b F} hb ↦ ?_⟩
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hF, x, hx, hxF⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hF⟩, b,
    hb, F, hF, rfl, _, mem_ran.mpr ⟨_, hDm hb⟩, hDm hb, x, hx, hxF⟩⟩
  rintro ⟨-, b', -, F', hF, hp, z, -, hz, x, hx, hxF⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨hF, x, (apply_eq_of_mem hDF hz).symm ▸ hx, hxF⟩

/-- **Diamond gives a full system of neighbourhoods on `ω₁`.** -/
theorem exists_fullSystem_of_diamondIn (hD : DiamondIn M) :
    ∃ T ∈ M, IsDenseSystemIn M T ∧ IsFullIn M T := by
  obtain ⟨D, hD, hDf, hDs, hDg⟩ := hD
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hord := isOrdinal_aleph1In (M := M)
  obtain ⟨o, ho⟩ : ∃ o : Ordinal.{u}, o.toZFSet = aleph1In M := ⟨_, hord.toZFSet_rank_eq⟩
  obtain ⟨f, hf, hff, L, hL, hLs, hLm⟩ := exists_list hD hDf
  have hfF := isFunction_of_isFunc hff.1
  -- the recursion
  let F := nsvFinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega)
  have hF : F ∈ M := nsvFinSubsetsIn_mem (prod_mem h1 hw)
  have hFc : F = codes M := by
    ext s
    rw [mem_nsvFinSubsetsIn (prod_mem h1 hw), codes, mem_b3FinSubsetsIn (prod_mem h1 hw)]
  have hR : rows M ∈ M := powersetIn_mem (prod_mem hw h1)
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 hord hR
    (show ∅ ∈ rows M from (mem_powersetIn (prod_mem hw h1)).mpr
      ⟨empty_mem M, ZFSet.empty_subset _⟩) (definable3_stageFam hw h1 hL hF)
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
        StageFam ZFSet.omega (aleph1In M) L F d.toZFSet (restrict T d.toZFSet)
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
      obtain ⟨y, hy, hys⟩ := exists_row_fam (M := M) ho hd hL
        (fun b F h ↦ (mem_finSets.mp (ZFSet.pair_mem_prod.mp (hLs h)).2).2) hrM hr hrr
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
  have hact {b d₀ : Ordinal.{u}} (hbd : b ≤ d₀)
      (h₀ : ActIn ZFSet.omega L F b.toZFSet d₀.toZFSet (restrict T d₀.toZFSet)) (d : Ordinal.{u})
      (hd₀ : d₀ ≤ d) (hd : d < o) :
      ActIn ZFSet.omega L F b.toZFSet d.toZFSet (restrict T d.toZFSet) := by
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
      obtain ⟨G, hG, hbG, h⟩ := ((key q.1 hqo).2.2.2 b.toZFSet
        (ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr ((hbd.trans hqd₀).trans_lt hqo))
        (mem_or_eq.mpr (hbd.trans hqd₀)) (ih q.1 hqd hqd₀ hqo)).2 s' (by rwa [ho] at hs') hsd'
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
  have hfull : IsFullIn M T := by
    intro Y hY hYs _ hYu
    obtain ⟨C, hC, hCc, hCr⟩ := isClubIn_reflect hT hf hff hY hYs hYu
    let X := ZFSet.sep (fun x ↦ ∃ G ∈ Y, ZFSet.pair x G ∈ f) (aleph1In M)
    have hX : X ∈ M := sep_mem_of_definable (by zfdef) h1
    obtain ⟨b, hbS, hbC⟩ := (hDg X ((mem_powersetIn h1).mpr ⟨hX, ZFSet.sep_subset⟩)).2 C hC hCc
    obtain ⟨hb, hbX⟩ := ZFSet.mem_sep.mp hbS
    refine ⟨b, hb, fun a ha hba n hn ↦ ?_⟩
    have hfam {G : ZFSet.{u}} : ZFSet.pair b G ∈ L ↔ G ∈ Y ∧ ∃ x ∈ b, ZFSet.pair x G ∈ f := by
      rw [hLm hb, hbX]
      constructor
      · rintro ⟨-, x, hx, hxG⟩
        obtain ⟨hxX, hxb⟩ := ZFSet.mem_inter.mp hx
        obtain ⟨-, G', hG', h⟩ := ZFSet.mem_sep.mp hxX
        exact ⟨hfF.2 _ _ _ h hxG ▸ hG', x, hxb, hxG⟩
      · rintro ⟨hG, x, hxb, hxG⟩
        exact ⟨hYs hG, x, ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr
          ⟨hord.isTransitive.mem_trans hxb hb, G, hG, hxG⟩, hxb⟩, hxG⟩
    have h₀ : ActIn ZFSet.omega L F b b (restrict T b) := fun s hs hsb ↦ by
      obtain ⟨G, hG, hGb, hx, hsG⟩ := hCr b hbC s (hFc ▸ hs) hsb
      have hbG := hfam.mpr ⟨hG, hx⟩
      exact ⟨G, mem_ran.mpr ⟨_, hbG⟩, ⟨hbG, hGb⟩, fun x hx hc ↦ hsG x hx ((hcovd hsb hb).mp hc)⟩
    obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ hb)
    obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
    have hle := (Ordinal.toZFSet_mem_toZFSet_iff.mp hba).le
    obtain ⟨G, -, hbG, h⟩ := ((key a hao).2.2.2 _ hb (.inl hba) (hact le_rfl h₀ a hle hao)).1 n hn
    exact ⟨G, (hfam.mp hbG.1).1, fun x hx ↦ hT_nb.mpr ⟨ha, h x hx⟩⟩
  exact ⟨T, hT, ⟨hTf, hself, hsys, hfull.isDenseIn fun a ha n hn b hab ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, hao, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ ha)
    obtain ⟨b, -, rfl⟩ := exists_toZFSet_eq (ZFSet.pair_mem_prod.mp
      (hyr (apply_mem_codomain hTf ha) (hT_nb.mp hab).2)).2
    exact (mem_or_eq.mpr ((hsys a).le (n := n) (.inr hab))).symm⟩, hfull⟩

end TopologyByExample.Forcing.SubOstaszewski
