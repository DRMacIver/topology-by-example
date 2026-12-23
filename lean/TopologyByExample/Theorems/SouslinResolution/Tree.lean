/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.Tree
public import TopologyByExample.Theorems.SouslinResolution.Space
import all TopologyByExample.Theorems.SubOstaszewski.Tree
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.SouslinResolution.Reduction

/-!
# The limit levels of a Souslin tree

The levels of a normal binary Souslin tree whose height is a limit ordinal are countably infinite,
and a node of such a level has infinitely many successors on each higher one. We number the nodes of
each limit level by the natural numbers. This gives restriction maps between the levels as they are
used for the resolutions in `TopologyByExample.Theorems.SouslinResolution.Labels`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

namespace TopologyByExample.SuslinLine.BinarySouslinTree

open SouslinResolution

/-- An increasing enumeration of limit ordinals which is continuous. -/
private theorem exists_limits : ∃ φ : OmegaOne → OmegaOne, StrictMono φ ∧
    (∀ c, IsSuccLimit (φ c)) ∧
    ∀ c, (∃ a, a < c) → ∀ α < φ c, ∃ e < c, ∀ d, e < d → d ≤ c → α < φ d := by
  obtain ⟨φ, hφ⟩ := exists_forall_of_step (Ω := OmegaOne) (A := OmegaOne)
    (fun c φ v ↦ IsLeast {y | IsSuccLimit y ∧ ∀ d < c, φ d < y} v)
    (fun c φ φ' v h hv ↦ by
      have : {y | IsSuccLimit y ∧ ∀ d < c, φ' d < y} = {y | IsSuccLimit y ∧ ∀ d < c, φ d < y} := by
        ext y
        exact and_congr_right fun _ ↦ forall₂_congr fun d hd ↦ by rw [h hd]
      rwa [this]) fun c φ _ ↦ by
      obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ((OmegaOne.countable_Iio c).image φ)
      obtain ⟨y, hby, hy⟩ := Levels.exists_closed OmegaOne.countable_Iio
        (fun _ ↦ OmegaOne.bddAbove_of_countable) succ b
      have hne : {y | IsSuccLimit y ∧ ∀ d < c, φ d < y}.Nonempty :=
        ⟨y, ⟨fun hm ↦ hm.not_lt hby, fun e he ↦ he.2 (lt_succ e) (hy e he.lt)⟩,
          fun d hd ↦ (hb (mem_image_of_mem _ hd)).trans_lt hby⟩
      exact ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne,
        fun z hz ↦ WellFoundedLT.min_le hz⟩
  have hmono : StrictMono φ := fun d c h ↦ (hφ c).1.2 d h
  refine ⟨φ, hmono, fun c ↦ (hφ c).1.1, fun c ⟨a, ha⟩ α hα ↦ ?_⟩
  by_cases hmax : ∃ b < c, ∀ d < c, d ≤ b
  · obtain ⟨b, hb, hd⟩ := hmax
    refine ⟨b, hb, fun d h1 h2 ↦ ?_⟩
    rcases h2.lt_or_eq with h | rfl
    · exact ((hd d h).not_gt h1).elim
    · exact hα
  · push Not at hmax
    obtain ⟨e, he, hαe⟩ : ∃ e < c, α < φ e := by
      by_contra! hn
      have hne : {y | ∀ d < c, φ d ≤ y}.Nonempty := ⟨α, hn⟩
      let y := wellFounded_lt.min _ hne
      have hy : ∀ d < c, φ d ≤ y := wellFounded_lt.min_mem _ hne
      have hy' : ∀ d < c, φ d < y := fun d hd ↦ by
        obtain ⟨d', h1, h2⟩ := hmax d hd
        exact (hmono h2).trans_le (hy d' h1)
      have hlim : IsSuccLimit y := by
        refine ⟨fun hm ↦ hm.not_lt (hy' a ha), fun b hb ↦ ?_⟩
        refine wellFounded_lt.not_lt_min {y | ∀ d < c, φ d ≤ y} (fun d hd ↦ ?_) hb.lt
        exact not_lt.mp fun hlt ↦ hb.2 hlt (hy' d hd)
      have hyα : y ≤ α := WellFoundedLT.min_le (s := {y | ∀ d < c, φ d ≤ y}) hn
      exact (((hφ c).2 ⟨hlim, hy'⟩).trans hyα).not_gt hα
    exact ⟨e, he, fun d h1 _ ↦ hαe.trans (hmono h1)⟩

/-- **The limit levels of a Souslin tree.** -/
theorem exists_levels_isSouslin (T : BinarySouslinTree) :
    ∃ L : Levels OmegaOne, L.IsSouslin := by
  classical
  obtain ⟨φ, hφ, hlim, hcont⟩ := exists_limits
  have hcone {a : OmegaOne} (ha : IsSuccLimit a) {t : T.Node} (ht : T.height t < a) :
      {s : T.Node | T.height s = a ∧ T.Prefix t s}.Infinite := T.infinite_cone ha ht
  -- the numbering of the levels
  have hν (c : OmegaOne) : Nonempty (ℕ ≃ {t : T.Node | T.height t = φ c}) := by
    have h1 := (T.countable_level (φ c)).to_subtype
    obtain ⟨t⟩ := T.nonempty.to_subtype
    obtain ⟨a, ha⟩ := (hlim c).nonempty_Iio
    obtain ⟨s, hs⟩ := T.exists_level a
    have h2 : {t : T.Node | T.height t = φ c}.Infinite :=
      Set.Infinite.mono (fun t ht ↦ And.left ht) (hcone (hlim c) (t := s) (hs ▸ ha))
    have := h2.to_subtype
    exact (nonempty_equiv_of_countable (α := ℕ))
  let ν (c : OmegaOne) : ℕ ≃ {t : T.Node | T.height t = φ c} := (hν c).some
  have hνh (c : OmegaOne) (n : ℕ) : T.height (ν c n) = φ c := (ν c n).property
  have hpre {d c : OmegaOne} (h : d ≤ c) (n : ℕ) : ∃ m, T.Prefix (ν d m) (ν c n) := by
    obtain ⟨s, hs, hp⟩ := T.initial (ν c n) (φ d) ((hφ.monotone h).trans_eq (hνh c n).symm)
    exact ⟨(ν d).symm ⟨s, hs⟩, by simpa using hp⟩
  have huniq {d c : OmegaOne} {m m' n : ℕ} (h : T.Prefix (ν d m) (ν c n))
      (h' : T.Prefix (ν d m') (ν c n)) : m = m' :=
    (ν d).injective (Subtype.ext (T.eq_of_prefix (T.prefix_of_le h h' (by simp only [hνh, le_refl]))
      (by simp only [hνh])))
  let res (d c : OmegaOne) (n : ℕ) : ℕ := if h : d ≤ c then (hpre h n).choose else 0
  have hres {d c : OmegaOne} (h : d ≤ c) (n : ℕ) : T.Prefix (ν d (res d c n)) (ν c n) := by
    have : res d c n = (hpre h n).choose := dite_eq_left h
    rw [this]
    exact (hpre h n).choose_spec
  let L : Levels OmegaOne :=
    { res := res
      res_self := fun c n ↦ huniq (hres le_rfl n) (T.prefix_refl _)
      res_res := fun n h1 h2 ↦
        huniq (T.prefix_trans (hres h1 _) (hres h2 n)) (hres (h1.trans h2) n)
      exists_ne := fun c n m hne ha ↦ by
        obtain ⟨α, hα, hαne⟩ : ∃ α < φ c, (ν c n).val.val α ≠ (ν c m).val.val α := by
          by_contra! hn
          refine hne ((ν c).injective (Subtype.ext (T.eq_of_prefix ⟨?_, fun a h ↦ hn a ?_⟩ ?_)))
          · simp only [hνh, le_refl]
          · rwa [hνh] at h
          · simp only [hνh]
        obtain ⟨e, he, h⟩ := hcont c ha α hα
        refine ⟨e, he, fun d h1 h2 heq ↦ hαne ?_⟩
        have hαd := h d h1 h2
        have h3 := (hres h2 n).2 α (hαd.trans_eq (hνh d _).symm)
        have h4 := (hres h2 m).2 α (hαd.trans_eq (hνh d _).symm)
        rw [← h3, ← h4, heq]
      infinite := fun {b c} n h ↦ by
        have h1 := hcone (hlim c) (t := ν b n) ((hνh b n).trans_lt (hφ h))
        refine Set.Infinite.mono ?_ (h1.preimage (f := fun t ↦ (ν c t).val) fun s hs ↦
          ⟨(ν c).symm ⟨s, hs.1⟩, by simp⟩)
        intro t ht
        exact huniq (hres (le_of_lt h) t) ht.2 }
  refine ⟨L, fun s hs ↦ ?_⟩
  let Y : Set T.Node := (fun p : OmegaOne × ℕ ↦ (ν p.1 p.2).val) '' s
  have hinj : Function.Injective fun p : OmegaOne × ℕ ↦ (ν p.1 p.2).val := by
    rintro ⟨c, n⟩ ⟨d, m⟩ h
    have h' : (ν c n).val = (ν d m).val := h
    obtain rfl : c = d := hφ.injective (by rw [← hνh c n, ← hνh d m, h'])
    rw [(ν c).injective (Subtype.ext h')]
  have hY : ¬ Y.Countable := fun h ↦ hs (countable_of_injective_of_countable_image hinj.injOn h)
  obtain ⟨v, hv⟩ := T.exists_dense_above hY
  have hle (a : OmegaOne) : a ≤ φ a := hφ.le_apply
  obtain ⟨w, hw, hvw⟩ := T.normal v (φ (T.height v)) (hle _)
  refine ⟨T.height v, (ν _).symm ⟨w, hw⟩, fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := T.exists_forall_mem_of_dense (B := {s | T.Prefix v s})
    (D := {s | ∃ y ∈ Y, T.Prefix y s ∧ φ e < T.height y})
    (fun s ⟨y, hy, hys, he⟩ t hst ↦ ⟨y, hy, T.prefix_trans hys hst, he⟩) fun s hs ↦ by
      obtain ⟨t, ht, hst⟩ := T.normal s (max (succ (φ e)) (T.height s)) (le_max_right _ _)
      obtain ⟨y, hy, hty⟩ := hv t (T.prefix_trans hs hst)
      exact ⟨y, ⟨y, hy, T.prefix_refl y,
        (lt_succ _).trans_le ((le_max_left _ _).trans (ht ▸ hty.1))⟩, T.prefix_trans hst hty⟩
  refine ⟨g, fun c hgc hbc t ht ↦ ?_⟩
  have hvt : T.Prefix v (ν c t) := by
    have h1 := hres hbc t
    rw [show res (T.height v) c t = _ from ht] at h1
    exact T.prefix_trans hvw (by simpa using h1)
  obtain ⟨_, ⟨p, hp, rfl⟩, h1, h2⟩ := hg _ hvt ((hgc.trans (hle c)).trans_eq (hνh c t).symm)
  have h3 : p.1 ≤ c := hφ.le_iff_le.mp (by simpa only [hνh] using h1.1)
  exact ⟨p, hp, hφ.lt_iff_lt.mp (by simpa only [hνh] using h2), h3, huniq (hres h3 t) h1⟩

end TopologyByExample.SuslinLine.BinarySouslinTree

namespace TopologyByExample

open SouslinResolution Cardinal Topology

/-- Under the continuum hypothesis `ω₁` lists the points of the stages. -/
private theorem exists_list (hCH : continuum.{0} = ℵ₁) :
    ∃ σ : OmegaOne → OmegaOne × (OmegaOne → ℕ∞) × ℕ, ∀ d x n, ∃ a,
      (σ a).1 = d ∧ EqOn x (σ a).2.1 (Iio d) ∧ (σ a).2.2 = n := by
  classical
  have hΩ : #OmegaOne = continuum := by rw [OmegaOne, mk_toType, Ordinal.card_omega, hCH]
  have hE : #(ℕ → ℕ∞) ≤ continuum := by
    rw [← power_def, mk_nat, ← continuum_power_aleph0]
    exact power_le_power_right (mk_le_aleph0.trans aleph0_le_continuum)
  have hle : #(OmegaOne × (ℕ → ℕ∞) × ℕ) ≤ #OmegaOne := by
    rw [mk_prod, mk_prod]
    simp only [lift_id, mk_nat, hΩ]
    calc continuum * (#(ℕ → ℕ∞) * ℵ₀) ≤ continuum * (continuum * ℵ₀) := by gcongr
      _ = continuum := by rw [continuum_mul_aleph0, continuum_mul_self]
  obtain ⟨j⟩ := (Cardinal.le_def _ _).mp hle
  have : Nonempty (OmegaOne × (ℕ → ℕ∞) × ℕ) := ⟨(Classical.arbitrary _, 0, 0)⟩
  choose κ hκ using fun d : OmegaOne ↦ countable_iff_exists_injOn.mp (OmegaOne.countable_Iio d)
  let π (a : OmegaOne) := Function.invFun j a
  refine ⟨fun a ↦ ((π a).1, fun e ↦ (π a).2.1 (κ (π a).1 e), (π a).2.2), fun d x n ↦ ?_⟩
  refine ⟨j (d, fun k ↦ x (Function.invFunOn (κ d) (Iio d) k), n), ?_⟩
  have hπ : π (j (d, fun k ↦ x (Function.invFunOn (κ d) (Iio d) k), n)) = _ :=
    Function.leftInverse_invFun j.injective _
  simp only [hπ, true_and, and_true]
  intro e he
  exact congrArg x ((hκ d).leftInvOn_invFunOn he).symm

/-- **The continuum hypothesis with a Souslin tree gives a compact Hausdorff space of countable
tightness which is not sequentially compact.** -/
theorem exists_compact_countablyTight_not_seqCompact_of_ch
    (h : SuslinLine.ExistsBinarySouslinTree) (hCH : continuum.{0} = ℵ₁) :
    ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧ CountablyTightSpace K ∧
      ¬ SeqCompactSpace K := by
  classical
  obtain ⟨T⟩ := h
  obtain ⟨L, hL⟩ := T.exists_levels_isSouslin
  obtain ⟨F, hF⟩ := L.exists_isStep_all OmegaOne.countable_Iio
  let _ := stage F univ
  have := Levels.compactSpace_univ hF
  have := Levels.countablyTightSpace_univ hF OmegaOne.countable_Iio
    (fun _ ↦ OmegaOne.bddAbove_of_countable) hL
  obtain ⟨σ, hσ⟩ := exists_list hCH
  let g (a : OmegaOne) (r : OmegaOne → ℕ∞) : Bool :=
    decide (coord F (σ a).1 (σ a).2.1 r = ((σ a).2.2 : ℕ∞))
  have hg (a : OmegaOne) : Continuous (g a) := by
    refine (continuous_bool_rng true).mpr ?_
    have : g a ⁻¹' {true} = coord F (σ a).1 (σ a).2.1 ⁻¹' {((σ a).2.2 : ℕ∞)} := by
      ext r
      simp [g]
    rw [this]
    exact IsClopen.preimage ⟨isClosed_singleton, ENat.isOpen_singleton (ENat.natCast_ne_top _)⟩
      (continuous_coord (mem_univ _) _)
  refine exists_compact_countablyTight_not_seqCompact OmegaOne.countable_Iio g hg
    (fun r r' hrr ↦ ?_) (fun r d ↦ ?_) (Ω := OmegaOne) ?B ?hB
  case B =>
    exact (Function.invFun (Cardinal.le_def (Set ℕ) OmegaOne |>.mp (by
      rw [mk_set, mk_nat, two_power_aleph0, OmegaOne, mk_toType, Ordinal.card_omega, hCH])).some)
  case hB =>
    exact fun s _ ↦ Function.invFun_surjective (Function.Embedding.injective _) s
  · -- the clopen sets separate the points
    refine funext fun d ↦ ?_
    refine (eqOn_iff_coord (F := F) (x := r) (y := r') isLowerSet_univ).mpr (fun d _ ↦ ?_)
      (mem_univ d)
    have hval (n : ℕ) : coord F d r r' = n ↔ r d = n := by
      obtain ⟨a, rfl, h2, rfl⟩ := hσ d r n
      have h3 : coord F (σ a).1 (σ a).2.1 = coord F (σ a).1 r :=
        (coord_congr_left (hF _).toIsResolving h2).symm
      have h4 := hrr a
      simp only [g, h3, decide_eq_decide] at h4
      rw [← h4, coord_of_eqOn (eqOn_refl r _)]
    by_cases ht : r d = ⊤
    · by_contra hne
      lift coord F d r r' to ℕ using (fun h ↦ hne (h.trans ht.symm)) with n
      exact hne ((hval n).mp rfl).symm
    · lift r d to ℕ using ht with n
      exact (hval n).mpr rfl
  · obtain ⟨r', h1, h2⟩ := Levels.exists_ne_forall_coord_eq hF
      (fun _ ↦ OmegaOne.bddAbove_of_countable)
      (((OmegaOne.countable_Iic d).image fun a ↦ ((σ a).1, (σ a).2.1))) r
    exact ⟨r', h1, fun a ha ↦ by
      simp only [g, h2 _ (mem_image_of_mem _ (mem_Iic.mpr ha))]⟩

assert_standard_axioms exists_compact_countablyTight_not_seqCompact_of_ch

end TopologyByExample
