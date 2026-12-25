/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Diamond
public import Mathlib.Topology.Instances.EReal.Lemmas
import Mathlib.Tactic
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Truncated points of a large product of extended real lines

Preparations for a recursive construction of a function space from the diamond principle. The points
of the space are the countable ordinals and the coordinates are indexed by an initial coordinate and
two coordinates for each countable ordinal. We study the truncation of a point of the product to a
set of coordinates, countable bases for the truncated points, nowhere dense subsets of a set, maps
between two sets for which the images of open sets have interior points, and the
Baire category theorem for compact sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

/-- The countable ordinals. -/
abbrev S : Type := OrdinalCombinatorics.OmegaOne

/-- The coordinates: an initial one, and two for each countable ordinal. -/
abbrev Ix : Type := Option (S × Bool)

/-- The product of extended real lines. -/
abbrev Q : Type := Ix → EReal

/-- The coordinates that are available before stage `s`. -/
def Lam (s : S) : Set Ix := {i | ∀ p, i = some p → p.1 < s}

/-- The point with the coordinates outside `L` replaced by zero. -/
noncomputable def tr (L : Set Ix) (y : Q) : Q :=
  open Classical in fun i ↦ if i ∈ L then y i else 0

theorem tr_apply_mem {L : Set Ix} {i : Ix} (h : i ∈ L) (y : Q) : tr L y i = y i := by
  simp [tr, h]

theorem tr_apply_not_mem {L : Set Ix} {i : Ix} (h : i ∉ L) (y : Q) : tr L y i = 0 := by
  simp [tr, h]

theorem continuous_tr (L : Set Ix) : Continuous (tr L) := by
  refine continuous_pi fun i ↦ ?_
  by_cases h : i ∈ L
  · simpa only [tr, h, ite_true] using continuous_apply i
  · simpa only [tr, h, ite_false] using continuous_const

theorem tr_tr {L L' : Set Ix} (h : L ⊆ L') (y : Q) : tr L (tr L' y) = tr L y := by
  funext i
  by_cases hi : i ∈ L
  · rw [tr_apply_mem hi, tr_apply_mem hi, tr_apply_mem (h hi)]
  · rw [tr_apply_not_mem hi, tr_apply_not_mem hi]

theorem tr_tr' {L L' : Set Ix} (h : L ⊆ L') (y : Q) : tr L' (tr L y) = tr L y := by
  funext i
  by_cases hi : i ∈ L
  · rw [tr_apply_mem (h hi)]
  · by_cases hi' : i ∈ L'
    · rw [tr_apply_mem hi']
    · rw [tr_apply_not_mem hi', tr_apply_not_mem hi]

theorem tr_congr {L : Set Ix} {y y' : Q} (h : ∀ i ∈ L, y i = y' i) : tr L y = tr L y' := by
  funext i
  by_cases hi : i ∈ L
  · rw [tr_apply_mem hi, tr_apply_mem hi, h i hi]
  · rw [tr_apply_not_mem hi, tr_apply_not_mem hi]

theorem eq_of_tr_eq {L : Set Ix} {y y' : Q} (h : tr L y = tr L y') {i : Ix} (hi : i ∈ L) :
    y i = y' i := by
  rw [← tr_apply_mem hi y, h, tr_apply_mem hi]

theorem tr_eq_of_subset {L L' : Set Ix} (h : L ⊆ L') {y y' : Q} (he : tr L' y = tr L' y') :
    tr L y = tr L y' := by
  rw [← tr_tr h y, he, tr_tr h]

theorem none_mem_Lam (s : S) : none ∈ Lam s := fun p hp ↦ by simp at hp

theorem some_mem_Lam {s t : S} {e : Bool} : some (t, e) ∈ Lam s ↔ t < s :=
  ⟨fun h ↦ h _ rfl, fun h p hp ↦ by obtain rfl := Option.some.inj hp; exact h⟩

theorem Lam_mono {s t : S} (h : s ≤ t) : Lam s ⊆ Lam t := fun _ hi p hp ↦ (hi p hp).trans_le h

theorem countable_Lam (s : S) : (Lam s).Countable := by
  have : Lam s ⊆ insert none (some '' (Iio s ×ˢ (univ : Set Bool))) := by
    rintro (_ | ⟨t, e⟩) h
    · exact mem_insert _ _
    · exact Or.inr ⟨(t, e), ⟨h _ rfl, mem_univ _⟩, rfl⟩
  exact (((to_countable (Iio s)).prod (to_countable _)).image _ |>.insert _).mono this

/-- Truncated points have a countable base. -/
theorem exists_base {L : Set Ix} (hL : L.Countable) : ∃ B : ℕ → Set Q, (∀ n, IsOpen (B n)) ∧
    (∀ n y, tr L y ∈ B n ↔ y ∈ B n) ∧ ∀ y O, IsOpen O → tr L y ∈ O →
      ∃ n, y ∈ B n ∧ ∀ y' ∈ B n, tr L y' ∈ O := by
  classical
  have := hL.to_subtype
  let r : Q → (L → EReal) := fun y i ↦ y i
  have hr : Continuous r := continuous_pi fun i ↦ continuous_apply _
  let e : (L → EReal) → Q := fun u i ↦ if h : i ∈ L then u ⟨i, h⟩ else 0
  have he : Continuous e := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i ∈ L
    · simpa only [e, h, dite_true] using continuous_apply _
    · simpa only [e, h, dite_false] using continuous_const
  have her (y : Q) : e (r y) = tr L y := by
    funext i
    by_cases h : i ∈ L <;> simp [e, r, tr, h]
  have hrr (y : Q) : r (tr L y) = r y := funext fun i ↦ tr_apply_mem i.property y
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis (L → EReal)
  have hne : b.Nonempty := by
    obtain ⟨t, ht, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : L → EReal)) isOpen_univ
    exact ⟨t, ht⟩
  obtain ⟨g, hg⟩ := hbc.exists_eq_range hne
  refine ⟨fun n ↦ r ⁻¹' g n, fun n ↦ (hb.isOpen (hg ▸ mem_range_self n)).preimage hr,
    fun n y ↦ by simp only [mem_preimage, hrr], fun y O hO hy ↦ ?_⟩
  obtain ⟨t, ht, hyt, htO⟩ := hb.exists_subset_of_mem_open
    (show r y ∈ e ⁻¹' O by rwa [mem_preimage, her]) (hO.preimage he)
  obtain ⟨n, rfl⟩ := hg ▸ ht
  exact ⟨n, hyt, fun y' hy' ↦ her y' ▸ htO hy'⟩

/-- A countable base for the points truncated to `L`. -/
noncomputable def basL (L : Set Ix) (n : ℕ) : Set Q :=
  open Classical in if h : L.Countable then (exists_base h).choose n else ∅

theorem isOpen_basL {L : Set Ix} (hL : L.Countable) (n : ℕ) : IsOpen (basL L n) := by
  rw [basL, dite_eq_left hL]; exact (exists_base hL).choose_spec.1 n

theorem tr_mem_basL {L : Set Ix} (hL : L.Countable) {n : ℕ} {y : Q} :
    tr L y ∈ basL L n ↔ y ∈ basL L n := by
  rw [basL, dite_eq_left hL]; exact (exists_base hL).choose_spec.2.1 n y

theorem exists_basL {L : Set Ix} (hL : L.Countable) {y : Q} {O : Set Q} (hO : IsOpen O)
    (hy : tr L y ∈ O) : ∃ n, y ∈ basL L n ∧ ∀ y' ∈ basL L n, tr L y' ∈ O := by
  simp only [basL, dite_eq_left hL]; exact (exists_base hL).choose_spec.2.2 y O hO hy

/-- Bases for tuples of truncated points. -/
theorem exists_basL_tuple {L : Set Ix} (hL : L.Countable) {k : ℕ} {y : Fin k → Q}
    {H : Set (Fin k → Q)} (hH : IsOpen H) (hy : (fun j ↦ tr L (y j)) ∈ H) :
    ∃ n : Fin k → ℕ, (∀ j, y j ∈ basL L (n j)) ∧
      ∀ y' : Fin k → Q, (∀ j, y' j ∈ basL L (n j)) → (fun j ↦ tr L (y' j)) ∈ H := by
  obtain ⟨u, hu, hs⟩ := isOpen_pi_iff'.1 hH _ hy
  choose n hn hn' using fun j ↦ exists_basL hL (hu j).1 (hu j).2
  exact ⟨n, hn, fun y' hy' ↦ hs fun j _ ↦ hn' j _ (hy' j)⟩

/-- The base for the points before stage `s`. -/
noncomputable abbrev bas (s : S) (n : ℕ) : Set Q := basL (Lam s) n

theorem isOpen_bas (s : S) (n : ℕ) : IsOpen (bas s n) := isOpen_basL (countable_Lam s) n

theorem tr_mem_bas {s t : S} (h : s ≤ t) {n : ℕ} {y : Q} :
    tr (Lam t) y ∈ bas s n ↔ y ∈ bas s n := by
  rw [← tr_mem_basL (countable_Lam s), tr_tr (Lam_mono h), tr_mem_basL (countable_Lam s)]

/-- An open set of truncated points at a limit stage depends locally on an earlier stage. -/
theorem exists_bas_limit {s : S} (hs : ∀ t < s, ∃ t' < s, t < t') {y : Q} {O : Set Q}
    (hO : IsOpen O) (hy : tr (Lam s) y ∈ O) {t₀ : S} (h₀ : t₀ < s) :
    ∃ t, t₀ ≤ t ∧ t < s ∧ ∃ n, y ∈ bas t n ∧ ∀ y' ∈ bas t n, tr (Lam s) y' ∈ O := by
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hO _ hy
  have : ∃ t, t₀ ≤ t ∧ t < s ∧ ∀ i ∈ I, i ∈ Lam s → i ∈ Lam t := by
    clear hu hI
    induction I using Finset.induction_on with
    | empty => exact ⟨t₀, le_rfl, h₀, by simp⟩
    | insert i I _ ih =>
      obtain ⟨t, h1, h2, h3⟩ := ih
      rcases i with _ | ⟨r, e⟩
      · refine ⟨t, h1, h2, fun i hi his ↦ ?_⟩
        rcases Finset.mem_insert.1 hi with rfl | hi
        · exact none_mem_Lam t
        · exact h3 i hi his
      · by_cases hr : r < s
        · obtain ⟨t', h4, h5⟩ := hs _ (max_lt h2 hr)
          refine ⟨t', h1.trans ((le_max_left _ _).trans h5.le), h4, fun i hi his ↦ ?_⟩
          rcases Finset.mem_insert.1 hi with rfl | hi
          · exact some_mem_Lam.2 ((le_max_right _ _).trans_lt h5)
          · exact Lam_mono ((le_max_left _ _).trans h5.le) (h3 i hi his)
        · refine ⟨t, h1, h2, fun i hi his ↦ ?_⟩
          rcases Finset.mem_insert.1 hi with rfl | hi
          · exact absurd (some_mem_Lam.1 his) hr
          · exact h3 i hi his
  obtain ⟨t, h1, h2, h3⟩ := this
  have key (w : Q) : ∀ i ∈ I, tr (Lam t) w i = tr (Lam s) w i := by
    intro i hi
    by_cases his : i ∈ Lam s
    · rw [tr_apply_mem his, tr_apply_mem (h3 i hi his)]
    · rw [tr_apply_not_mem his, tr_apply_not_mem fun h ↦ his (Lam_mono h2.le h)]
  have hV : IsOpen ((I : Set Ix).pi u) := isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1
  obtain ⟨n, hn, hn'⟩ := exists_basL (countable_Lam t) (y := y) hV
    fun i hi ↦ (key y i hi).symm ▸ (hu i hi).2
  exact ⟨t, h1, h2, n, hn, fun y' hy' ↦ hI fun i hi ↦ key y' i hi ▸ hn' y' hy' i hi⟩

/-- Every open set depends locally on a stage. -/
theorem exists_bas {y : Q} {O : Set Q} (hO : IsOpen O) (hy : y ∈ O) (t₀ : S) :
    ∃ t, t₀ ≤ t ∧ ∃ n, y ∈ bas t n ∧ bas t n ⊆ O := by
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.1 hO _ hy
  have : ∃ t, t₀ ≤ t ∧ ∀ i ∈ I, i ∈ Lam t := by
    clear hu hI
    induction I using Finset.induction_on with
    | empty => exact ⟨t₀, le_rfl, by simp⟩
    | insert i I _ ih =>
      obtain ⟨t, h1, h3⟩ := ih
      rcases i with _ | ⟨r, e⟩
      · refine ⟨t, h1, fun i hi ↦ ?_⟩
        rcases Finset.mem_insert.1 hi with rfl | hi
        · exact none_mem_Lam t
        · exact h3 i hi
      · obtain ⟨t', h5⟩ := exists_gt (max t r)
        refine ⟨t', h1.trans ((le_max_left _ _).trans h5.le), fun i hi ↦ ?_⟩
        rcases Finset.mem_insert.1 hi with rfl | hi
        · exact some_mem_Lam.2 ((le_max_right _ _).trans_lt h5)
        · exact Lam_mono ((le_max_left _ _).trans h5.le) (h3 i hi)
  obtain ⟨t, h1, h3⟩ := this
  have key (w : Q) : ∀ i ∈ I, tr (Lam t) w i = w i := fun i hi ↦ tr_apply_mem (h3 i hi) w
  have hV : IsOpen ((I : Set Ix).pi u) := isOpen_set_pi I.finite_toSet fun i hi ↦ (hu i hi).1
  obtain ⟨n, hn, hn'⟩ := exists_basL (countable_Lam t) (y := y) hV
    fun i hi ↦ (key y i hi).symm ▸ (hu i hi).2
  exact ⟨t, h1, n, hn, fun y' hy' ↦ hI fun i hi ↦ key y' i hi ▸ hn' y' hy' i hi⟩

/-! ### Nowhere dense subsets -/

section General

variable {Z Z' Z'' : Type*} [TopologicalSpace Z] [TopologicalSpace Z'] [TopologicalSpace Z'']

/-- The set `E` is nowhere dense in `T`. -/
def Nwd (T E : Set Z) : Prop :=
  ∀ O, IsOpen O → (T ∩ O).Nonempty → ∃ O', IsOpen O' ∧ O' ⊆ O ∧ (T ∩ O').Nonempty ∧
    ∀ x ∈ T ∩ O', x ∉ E

/-- The map `f` maps `T'` onto `T`, and images of open sets have interior points. -/
structure Semi (T' : Set Z') (T : Set Z) (f : Z' → Z) : Prop where
  /-- The map goes to `T`. -/
  maps : ∀ y ∈ T', f y ∈ T
  /-- The map is onto. -/
  onto : ∀ u ∈ T, ∃ y ∈ T', f y = u
  /-- Images of open sets have interior points. -/
  semi : ∀ O, IsOpen O → (T' ∩ O).Nonempty → ∃ G, IsOpen G ∧ (T ∩ G).Nonempty ∧
    ∀ u ∈ T ∩ G, ∃ y ∈ T' ∩ O, f y = u

theorem Nwd.mono {T E E' : Set Z} (h : Nwd T E') (hE : E ⊆ E') : Nwd T E := by
  intro O hO hT
  obtain ⟨O', h1, h2, h3, h4⟩ := h O hO hT
  exact ⟨O', h1, h2, h3, fun x hx hxE ↦ h4 x hx (hE hxE)⟩

theorem Semi.comp {T'' : Set Z''} {T' : Set Z'} {T : Set Z} {f : Z' → Z} {g : Z'' → Z'}
    (hf : Semi T' T f) (hg : Semi T'' T' g) : Semi T'' T (f ∘ g) where
  maps y hy := hf.maps _ (hg.maps y hy)
  onto u hu := by
    obtain ⟨y, hy, rfl⟩ := hf.onto u hu
    obtain ⟨z, hz, rfl⟩ := hg.onto y hy
    exact ⟨z, hz, rfl⟩
  semi O hO hT := by
    obtain ⟨G, hG, hGT, h1⟩ := hg.semi O hO hT
    obtain ⟨G', hG', hGT', h2⟩ := hf.semi G hG hGT
    refine ⟨G', hG', hGT', fun u hu ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := h2 u hu
    obtain ⟨z, hz, rfl⟩ := h1 y hy
    exact ⟨z, hz, rfl⟩

theorem Semi.congr {T' : Set Z'} {T : Set Z} {f g : Z' → Z} (hf : Semi T' T f)
    (h : ∀ y ∈ T', f y = g y) : Semi T' T g where
  maps y hy := h y hy ▸ hf.maps y hy
  onto u hu := by
    obtain ⟨y, hy, rfl⟩ := hf.onto u hu
    exact ⟨y, hy, (h y hy).symm⟩
  semi O hO hT := by
    obtain ⟨G, hG, hGT, h1⟩ := hf.semi O hO hT
    refine ⟨G, hG, hGT, fun u hu ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := h1 u hu
    exact ⟨y, hy, (h y hy.1).symm⟩

theorem Semi.id (T : Set Z) : Semi T T (fun y ↦ y) where
  maps _ hy := hy
  onto u hu := ⟨u, hu, rfl⟩
  semi O hO hT := ⟨O, hO, hT, fun u hu ↦ ⟨u, hu, rfl⟩⟩

/-- Preimages of nowhere dense sets are nowhere dense. -/
theorem Nwd.preimage {T' : Set Z'} {T E : Set Z} {f : Z' → Z} (h : Nwd T E) (hf : Semi T' T f)
    (hc : Continuous f) : Nwd T' (f ⁻¹' E) := by
  intro O hO hT
  obtain ⟨G, hG, hGT, h1⟩ := hf.semi O hO hT
  obtain ⟨O', h2, h3, ⟨u, hu, huO⟩, h4⟩ := h G hG hGT
  obtain ⟨y, hy, rfl⟩ := h1 u ⟨hu, h3 huO⟩
  exact ⟨O ∩ f ⁻¹' O', hO.inter (h2.preimage hc), inter_subset_left, ⟨y, hy.1, hy.2, huO⟩,
    fun x hx ↦ h4 _ ⟨hf.maps x hx.1, hx.2.2⟩⟩

/-- Every nonempty relatively open subset of `T` is infinite. -/
def Perf (T : Set Z) : Prop :=
  ∀ O, IsOpen O → (T ∩ O).Nonempty → ∀ e : Set Z, e.Finite → ∃ x ∈ T ∩ O, x ∉ e

theorem Semi.perf {T' : Set Z'} {T : Set Z} {f : Z' → Z} (hf : Semi T' T f) (h : Perf T) :
    Perf T' := by
  intro O hO hT e he
  obtain ⟨G, hG, hGT, h1⟩ := hf.semi O hO hT
  obtain ⟨u, hu, hue⟩ := h G hG hGT _ (he.image f)
  obtain ⟨y, hy, rfl⟩ := h1 u hu
  exact ⟨y, hy, fun hye ↦ hue (mem_image_of_mem f hye)⟩

/-- The Baire category theorem in a compact set. -/
theorem exists_generic [T2Space Z] {T : Set Z} (hT : IsCompact T) {ι : Type*} [Countable ι]
    {E : ι → Set Z} (hE : ∀ i, IsClosed (E i)) (hn : ∀ i, Nwd T (E i)) {O : Set Z}
    (hO : IsOpen O) (hTO : (T ∩ O).Nonempty) : ∃ x ∈ T ∩ O, ∀ i, x ∉ E i := by
  have : CompactSpace T := isCompact_iff_compactSpace.1 hT
  have hd : Dense (⋂ i, ((↑) : T → Z) ⁻¹' (E i)ᶜ) := by
    refine dense_iInter_of_isOpen (fun i ↦ (hE i).isOpen_compl.preimage continuous_subtypeVal)
      fun i ↦ ?_
    rw [dense_iff_inter_open]
    rintro U hU ⟨x, hx⟩
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨O', -, h2, ⟨u, hu⟩, h4⟩ := hn i V hV ⟨x, x.property, hx⟩
    exact ⟨⟨u, hu.1⟩, h2 hu.2, h4 u hu⟩
  obtain ⟨x, hxO, hx⟩ := hd.inter_open_nonempty _ (hO.preimage continuous_subtypeVal)
    (let ⟨x, hx⟩ := hTO; ⟨⟨x, hx.1⟩, hx.2⟩)
  exact ⟨x, ⟨x.property, hxO⟩, fun i ↦ mem_iInter.1 hx i⟩

end General

end TopologyByExample.OpenProblems.Resolved.CpGrow
