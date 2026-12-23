/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.RunTable

/-!
# Towers and their tables

Let `W` be filtered by models with the tables `C` and `C'`. A tower described by tables is a tower
along these models (`RunData.exists_codedRun`), and each tower along the models has a description in
`W` (`CodedRun.exists_runData`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
  Forcing.OCAZFC Forcing.MillerReflect

/-- The set `C` is the table of the subsets of `D` in the models `N ε`. -/
@[expose] def TableOf (W : Set ZFSet.{u}) [TransitiveModel W] (N : ZFSet.{u} → Set ZFSet.{u})
    (D C : ZFSet.{u}) : Prop :=
  ∀ ε ∈ aleph1In W, ∀ x, ZFSet.pair ε x ∈ C ↔ x ∈ N ε ∧ x ⊆ D

theorem st_rd_of_subset {α : Type} [Coded α] {x : ZFSet.{u}} (hx : x ⊆ ZFSet.omega) :
    st (rd α x) = x := by
  ext y
  rw [mem_st]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ha
  · exact fun hy ↦ ⟨de α y, by rwa [rd, mem_ofPred_eq, en_de (hx hy)], (en_de (hx hy)).symm⟩

section Values

variable {W : Set ZFSet.{u}} [TransitiveModel W] {F : ZFSet.{u}}
  (hf : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F)

include hf

theorem valIn_eq {T : Set ℕ} (hT : FilterMiller.Real W T) : valIn W F T = ofFun F T := by
  have hP : st T ∈ powersetIn W ZFSet.omega := (mem_powersetIn omega_mem).mpr ⟨hT, st_subset T⟩
  ext j
  constructor
  · rintro ⟨S, -, h1, h2⟩
    rw [pair_mem_iff_apply hf hP] at h1
    rwa [ofFun, ← h1, rd_st]
  · intro hj
    obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp (apply_mem_codomain hf hP)
    refine ⟨ofFun F T, real_rd h1, (pair_mem_iff_apply hf hP).mpr ?_, hj⟩
    exact st_rd_of_subset h2

theorem indIn_iff {a : Set ℕ} : IndIn W F a ↔ Ind W (ofFun F) a := by
  refine exists_congr fun h ↦ and_congr_right fun _ ↦ and_congr (forall_congr' fun l ↦ ?_)
    (forall_congr' fun Δ ↦ forall_congr' fun hΔ ↦ forall_congr' fun _ ↦ ?_)
  · exact ⟨fun ⟨m, hm⟩ ↦ (Set.finite_Iic m).subset hm, fun h ↦ h.bddAbove⟩
  · rw [almostEq_iff_eventually, eventually_atTop, valIn_eq hf hΔ]
    simp only [mem_img]

end Values

/-- Validity depends only on the members of the tower. -/
theorem Valid.of_range {g g' : Set (ℕ × ℕ × ℕ)} (h : range (stream g) = range (stream g'))
    {y : Set (ℕ × ℕ)} (hy : Valid g y) : Valid g' y := by
  have h1 (i : Idx) : ∃ k, cond (stream g) k = cond (stream g') i :=
    exists_cond (stream_sub g) (h ▸ cond_mem i)
  have h2 (i : Idx) : ∃ k, cond (stream g') k = cond (stream g) i :=
    exists_cond (stream_sub g') (h ▸ cond_mem i)
  refine ⟨fun i j ↦ ?_, fun j i ↦ ?_⟩
  · obtain ⟨k, hk⟩ := h1 i
    rw [← hk]
    exact hy.1 k j
  · obtain ⟨k, hk⟩ := h1 i
    obtain ⟨l, hl⟩ := hy.2 j k
    obtain ⟨i', hi'⟩ := h2 l
    exact ⟨i', by rwa [hi', ← hk]⟩

theorem stream_copies (U : Set (ℕ × ℕ)) : stream (copies U) 1 = res (part ℕ 1 U) (part ℕ 0 U) :=
  rfl

private theorem symmDiff_eq (X : Set ℕ) (σ : Finset ℕ) :
    {n | ¬ (n ∈ X ↔ n ∈ σ)} = symmDiff X σ := by
  ext n
  simp only [mem_ofPred_eq, mem_symmDiff, Finset.mem_coe]
  tauto

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)] {F C C' f u : ZFSet.{u}}

omit [TransitiveModel W] in
/-- The code of a stage enumerates the tower before the stage. -/
theorem StageData.range_eq {δ a : ZFSet.{u}} {g : Set (ℕ × ℕ × ℕ)}
    (h : StageData W C C' u δ a g) : range (stream g) =
      upTo (fun δ ↦ part ℕ 0 (rowOf u δ)) (fun δ ↦ part ℕ 1 (rowOf u δ)) δ := by
  ext p
  constructor
  · rintro ⟨n, rfl⟩
    rcases h.hits n with h1 | ⟨γ, hγ, h1, h2⟩
    · refine .inl (Prod.ext (eq_empty_of_forall_notMem h1) (eq_empty_of_forall_notMem fun k hk ↦
        h1 k (stream_sub g n hk)))
    · exact .inr ⟨γ, hγ, (Prod.ext (Set.ext h1) (Set.ext h2)).symm⟩
  · rintro (rfl | ⟨γ, hγ, rfl⟩)
    · exact ⟨0, rfl⟩
    · obtain ⟨e, -, -, h1, h2⟩ := h.table
      obtain ⟨n, hn⟩ := h1 γ hγ
      obtain ⟨h3, h4⟩ := h2 γ hγ n hn
      exact ⟨n + 1, Prod.ext (Set.ext h3) (Set.ext h4)⟩

/-- **A described tower is a tower along the models.** -/
theorem RunData.exists_codedRun (h : RunData W (aleph1In W) C C' F f u) (hN : Filtration W N)
    (hf : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F)
    (hC : TableOf W N ZFSet.omega C)
    (hC' : TableOf W N (ZFSet.prod (aleph1In W) ZFSet.omega) C') (hfW : f ∈ W) (hu : u ∈ W) :
    ∃ G, CodedRun W N F (apply f) G (rowOf u) := by
  have hv {δ a : ZFSet.{u}} (hδ : δ ∈ aleph1In W) : ZFSet.pair δ a ∈ f ↔ a = apply f δ :=
    pair_mem_iff_apply h.func hδ
  have hidx (δ) (hδ : δ ∈ aleph1In W) := apply_mem_codomain h.func hδ
  have hst (δ : ZFSet.{u}) : ∃ g, δ ∈ aleph1In W → FilterMiller.Real W g ∧
      StageData W C C' u δ (apply f δ) g := by
    by_cases hδ : δ ∈ aleph1In W
    · obtain ⟨g, hg⟩ := h.stage δ hδ _ (hidx δ hδ) ((hv hδ).mpr rfl)
      exact ⟨g, fun _ ↦ hg⟩
    · exact ⟨∅, fun h ↦ (hδ h).elim⟩
  choose G hG using hst
  have ho := isOrdinal_aleph1In (M := W)
  have hcode (δ) (hδ : δ ∈ aleph1In W) : FilterMiller.Real (N (apply f δ)) (G δ) :=
    ((hC _ (hidx δ hδ) _).mp (hG δ hδ).2.code).1
  have hfam : STerm W (fun ρ ↦ rowOf u (ρ 0)) := pair_en_def hu (.var 1) (.ofDef (.var 0))
  have hpart (δ) (hδ : δ ∈ aleph1In W) (k : ℕ) : FilterMiller.Real W (part ℕ k (rowOf u δ)) :=
    STerm.real_of (part_sterm hfam k) (ρ := fun _ ↦ δ) fun _ ↦ trans aleph1In_mem hδ
  have hinter {S T : Set ℕ} (hS : FilterMiller.Real W S) (hT : FilterMiller.Real W T) :
      FilterMiller.Real W (S ∩ T) := STerm.real ((STerm.const hS).inter (.const hT))
  refine ⟨G, ⟨hidx, fun δ hδ γ hγ ↦ ?_, fun δ hδ ↦ towerIn_stream (hcode δ hδ) (hG δ hδ).2.tower,
    fun δ hδ ↦ (hG δ hδ).2.range_eq, fun δ hδ ↦ ?_, fun δ hδ γ hγ ↦
      eventually_atTop.mpr (h.sub δ hδ γ hγ), fun δ hδ ↦ genericFor_iff.mpr fun D hD ↦ ?_⟩,
    hcode, fun δ hδ ↦ h.above δ hδ _ (hidx δ hδ) ((hv hδ).mpr rfl),
    ⟨f, hfW, h.func, fun _ _ ↦ rfl⟩, hfam, fun δ hδ ↦ ?_, fun δ hδ ↦ ?_, fun y hy β hβ ↦ ?_⟩
  · have hγ1 := ho.isTransitive _ hδ hγ
    exact h.lt δ hδ γ hγ _ (hidx γ hγ1) _ (hidx δ hδ) ((hv hγ1).mpr rfl) ((hv hδ).mpr rfl)
  · rw [← (hG δ hδ).2.range_eq]
    exact (hG δ hδ).2.codes
  · exact (hG δ hδ).2.generic D (hN.sub _ (hidx δ hδ) hD)
      ((hC _ (hidx δ hδ) _).mpr ⟨hD, st_subset D⟩)
  · obtain ⟨e, -, h1, h2, h3⟩ := (hG δ hδ).2.table
    refine ⟨e, ((hC' _ (hidx δ hδ) _).mp h1).1, h2, fun γ hγ n hn ↦ ?_⟩
    obtain ⟨h4, h5⟩ := h3 γ hγ n hn
    exact Prod.ext (Set.ext h4) (Set.ext h5)
  · exact fun h1 ↦ h.large δ hδ ((indIn_iff hf).mpr h1)
  · obtain ⟨δ, hδ, hβδ, a, -, hda, h1, g, -, hg, hk⟩ := h.kills y hy β hβ
    obtain rfl := (hv hδ).mp hda
    have he : range (stream (G δ)) = range (stream g) :=
      (hG δ hδ).2.range_eq.trans hg.range_eq.symm
    refine ⟨δ, hδ, hβδ, ((hC _ (hidx δ hδ) _).mp h1).1, fun hV σ h2 ↦ hk (hV.of_range he) σ ?_⟩
    rw [almostEq_iff_eventually, eventually_atTop, he] at h2
    rwa [symmDiff_eq, valIn_eq hf (hpart δ hδ 0),
      valIn_eq hf (hinter (hpart δ hδ 1) (hpart δ hδ 0))]

/-- **Each tower along the models has a description.** -/
theorem CodedRun.exists_runData {ε : ZFSet.{u} → ZFSet.{u}} {G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)}
    {U : ZFSet.{u} → Set (ℕ × ℕ)} (h : CodedRun W N F ε G U) (hN : Filtration W N)
    (hf : ZFSet.IsFunc (powersetIn W ZFSet.omega) (powersetIn W ZFSet.omega) F)
    (hC : TableOf W N ZFSet.omega C)
    (hC' : TableOf W N (ZFSet.prod (aleph1In W) ZFSet.omega) C') :
    ∃ f ∈ W, ∃ u ∈ W, RunData W (aleph1In W) C C' F f u := by
  have hO := aleph1In_mem (M := W)
  have ho := isOrdinal_aleph1In (M := W)
  obtain ⟨f, hfW, hff, hfe⟩ := h.seq
  let u := ZFSet.sep (fun p ↦ ∃ δ ∈ aleph1In W, ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
    p = ZFSet.pair δ n ∧ de (ℕ × ℕ) n ∈ U δ) (ZFSet.prod (aleph1In W) ZFSet.omega)
  have huW : u ∈ W := by
    refine sep_mem_of_definable ?_ (prod_mem hO omega_mem)
    have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ρ 2 = ZFSet.pair (ρ 1) (ρ 0)) := by zfdef
    have h2 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0) ∈ U (ρ 1)) :=
      (DefinablePred.reindex h.fam (fun | 0 => 0 | n + 1 => n + 1)).of_iff fun _ _ ↦ Iff.rfl
    exact .bex_const trans hO (.bex_const trans omega_mem (.and h1 h2))
  have hrow {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In W) : rowOf u δ = U δ := by
    ext a
    change ZFSet.pair δ (en a) ∈ u ↔ _
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, δ', -, n, -, he, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [de_en] at h1
    · exact fun h1 ↦ ⟨⟨hδ, en_mem_omega a⟩, δ, hδ, _, en_mem_omega a, rfl, by rwa [de_en]⟩
  have hv {δ a : ZFSet.{u}} (hδ : δ ∈ aleph1In W) (h1 : ZFSet.pair δ a ∈ f) : a = ε δ :=
    ((pair_mem_iff_apply hff hδ).mp h1).trans (hfe δ hδ)
  have hpart (δ) (hδ : δ ∈ aleph1In W) (k : ℕ) : FilterMiller.Real W (part ℕ k (U δ)) :=
    STerm.real_of (part_sterm h.fam k) (ρ := fun _ ↦ δ) fun _ ↦ trans aleph1In_mem hδ
  have hinter {S T : Set ℕ} (hS : FilterMiller.Real W S) (hT : FilterMiller.Real W T) :
      FilterMiller.Real W (S ∩ T) := STerm.real ((STerm.const hS).inter (.const hT))
  have hstage (δ) (hδ : δ ∈ aleph1In W) : StageData W C C' u δ (ε δ) (G δ) := by
    have hi := h.run.idx δ hδ
    have hδs := ho.isTransitive _ hδ
    have hrange := h.run.range_eq δ hδ
    refine ⟨(hC _ hi _).mpr ⟨h.code δ hδ, st_subset _⟩, (h.run.towerIn δ hδ).tower, fun n ↦ ?_,
      ?_, ?_, fun D _ hD ↦ ?_⟩
    · have h1 : stream (G δ) n ∈ upTo _ _ δ := hrange ▸ mem_range_self n
      rcases h1 with h1 | ⟨γ, hγ, h1⟩
      · exact .inl fun k hk ↦ by rw [h1] at hk; exact hk
      · refine .inr ⟨γ, hγ, ?_⟩
        rw [← h1, hrow (hδs hγ), stream_copies]
        exact ⟨fun _ ↦ Iff.rfl, fun _ ↦ Iff.rfl⟩
    · obtain ⟨e, he, h1, h2⟩ := h.table δ hδ
      have hδN : δ ∈ N (ε δ) := by
        obtain ⟨f, hf, hff, -⟩ := hN.aleph1 _ hi δ hδ
        have h1 := dom_mem (M := N (ε δ)) hf
        rwa [dom_eq_of_isFunc hff] at h1
      have he' := inter_mem he (prod_mem hδN (omega_mem (M := N (ε δ))))
      refine ⟨_, hN.sub _ hi he', (hC' _ hi _).mpr ⟨he', fun z hz ↦ ?_⟩, fun γ hγ ↦ ?_,
        fun γ hγ n hn ↦ ?_⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp hz).2
        exact ZFSet.pair_mem_prod.mpr ⟨hδs ha, hb⟩
      · obtain ⟨n, hn⟩ := h1 γ hγ
        exact ⟨n, ZFSet.mem_inter.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hγ, en_mem_omega n⟩⟩⟩
      · rw [h2 γ hγ n (ZFSet.mem_inter.mp hn).1, hrow (hδs hγ), stream_copies]
        exact ⟨fun _ ↦ Iff.rfl, fun _ ↦ Iff.rfl⟩
    · rw [hrow hδ, hrange]
      exact h.run.codes δ hδ
    · rw [hrow hδ]
      exact genericFor_iff.mp (h.run.generic δ hδ) D ((hC _ hi _).mp hD).1
  refine ⟨f, hfW, u, huW, hff, fun δ hδ γ hγ a _ b _ h1 h2 ↦ ?_, fun δ hδ a _ h1 ↦ ?_,
    fun δ hδ γ hγ ↦ ?_, fun δ hδ h1 ↦ ?_, fun δ hδ a _ h1 ↦ ?_, fun y hy β hβ ↦ ?_⟩
  · rw [hv (ho.isTransitive _ hδ hγ) h1, hv hδ h2]
    exact h.run.lt δ hδ γ hγ
  · exact hv hδ h1 ▸ h.above δ hδ
  · rw [hrow hδ, hrow (ho.isTransitive _ hδ hγ)]
    exact eventually_atTop.mp (h.run.sub δ hδ γ hγ)
  · rw [hrow hδ] at h1
    exact h.large δ hδ ((indIn_iff hf).mp h1)
  · obtain rfl := hv hδ h1
    exact ⟨G δ, hN.sub _ (h.run.idx δ hδ) (h.code δ hδ), hstage δ hδ⟩
  · obtain ⟨δ, hδ, hβδ, h1, h2⟩ := h.kills y hy β hβ
    have hi := h.run.idx δ hδ
    refine ⟨δ, hδ, hβδ, ε δ, hi, (pair_mem_iff_apply hff hδ).mpr (hfe δ hδ).symm,
      (hC _ hi _).mpr ⟨h1, st_subset _⟩, G δ, hN.sub _ hi (h.code δ hδ), hstage δ hδ,
      fun hV σ h3 ↦ h2 hV σ ?_⟩
    rw [hrow hδ, symmDiff_eq, valIn_eq hf (hpart δ hδ 0),
      valIn_eq hf (hinter (hpart δ hδ 1) (hpart δ hδ 0))] at h3
    rwa [almostEq_iff_eventually, eventually_atTop]

end TopologyByExample.TrivialAutomorphisms
