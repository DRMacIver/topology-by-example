/-
Copyright (c) 2026 David R. MacIver and Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.KCSquare
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# A fan with cofinite rows

Following the argument in `notes/theorem-families/family-covers.md`, give each row the
cofinite topology and require each column to converge to a common point. The number of
rows on a level is chosen quadratically so that one can defeat single selections by counting
digits at each coordinate. The finite matching argument is adapted from the cross fan.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteRows

open CoverGames

/-- Row indices at a given level. -/
abbrev Digit (n : ℕ) := Fin ((n + 1) * (n + 1))

/-- Labels for the columns. -/
abbrev Label := ∀ n : ℕ, Digit n

/-- Levels of rows together with a common limit along the columns. -/
inductive Fan
  /-- The common limit. -/
  | tip
  /-- The point at level `n` in column `y`. -/
  | pt (n : ℕ) (y : Label)

open Fan

instance : TopologicalSpace Fan where
  IsOpen s := (tip ∈ s → ∀ y, ∀ᶠ n in cofinite, pt n y ∈ s) ∧
    (∀ n y, pt n y ∈ s → ∀ᶠ z : Label in cofinite, z n = y n → pt n z ∈ s)
  isOpen_univ := ⟨fun _ _ ↦ .of_forall fun _ ↦ trivial, fun _ _ _ ↦ .of_forall fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨fun h y ↦ (hs.1 h.1 y).and (ht.1 h.2 y), fun n y h ↦
      ((hs.2 n y h.1).and (ht.2 n y h.2)).mono fun _ hz e ↦ ⟨hz.1 e, hz.2 e⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro ⟨s, hs, hp⟩ y
      exact ((h s hs).1 hp y).mono fun _ hx ↦ mem_sUnion_of_mem hx hs
    · rintro n y ⟨s, hs, hy⟩
      exact ((h s hs).2 n y hy).mono fun _ hx e ↦ mem_sUnion_of_mem (hx e) hs

private theorem opens {s : Set Fan} : IsOpen s ↔
    (tip ∈ s → ∀ y, ∀ᶠ n in cofinite, pt n y ∈ s) ∧
    (∀ n y, pt n y ∈ s → ∀ᶠ z : Label in cofinite, z n = y n → pt n z ∈ s) := Iff.rfl

private def column (y : Label) := insert tip (range fun n ↦ pt n y)

private theorem compact_column (y : Label) : IsCompact (column y) := by
  have ht : Tendsto (fun n ↦ pt n y) cofinite (𝓝 tip) :=
    tendsto_nhds.mpr fun _ hu hp ↦ (opens.mp hu).1 hp y
  exact ht.isCompact_insert_range_of_cofinite

private theorem finite_holes {s : Set Fan} (hs : IsOpen s) (n : ℕ) (y : Label)
    (hy : pt n y ∈ s) : {z : Label | z n = y n ∧ pt n z ∉ s}.Finite := by
  have h := (opens.mp hs).2 n y hy
  exact (eventually_cofinite.mp h).subset fun _ hz hmem ↦ hz.2 (hmem hz.1)

private theorem compact_level (n : ℕ) : IsCompact (range (pt n)) := by
  classical
  rw [show range (pt n) = ⋃ j : Digit n, pt n '' {z : Label | z n = j} by
    ext x
    simp only [mem_range, mem_iUnion, mem_image, mem_ofPred_eq]
    grind]
  apply isCompact_iUnion
  intro j
  by_cases h : ∃ y : Label, y n = j
  · obtain ⟨y, rfl⟩ := h
    apply isCompact_iff_finite_subcover.mpr
    intro ι U hu hU
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hU (mem_image_of_mem _ (show y n = y n from rfl)))
    obtain ⟨t, ht⟩ := ((finite_holes (hu i) n y hi).image (pt n)).isCompact.elim_finite_subcover
      U hu (by rintro _ ⟨z, hz, rfl⟩; exact hU ⟨z, hz.1, rfl⟩)
    refine ⟨insert i t, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    by_cases hz' : pt n z ∈ U i
    · exact mem_biUnion (Finset.mem_insert_self i t) hz'
    · obtain ⟨k, hk, he⟩ := mem_iUnion₂.mp (ht ⟨z, ⟨hz, hz'⟩, rfl⟩)
      exact mem_biUnion (Finset.mem_insert_of_mem hk) he
  · simp [show {z : Label | z n = j} = ∅ from eq_empty_of_forall_notMem fun z hz ↦ h ⟨z, hz⟩]

instance : CompactlyCoherentSpace Fan := by
  apply CompactlyCoherentSpace.of_isOpen
  intro s hs
  have aux : ∀ K : Set Fan, IsCompact K →
      ∃ u : Set Fan, IsOpen u ∧ ∀ x ∈ K, x ∈ u ↔ x ∈ s := by
    intro K hk
    obtain ⟨u, hu, he⟩ := isOpen_induced_iff.mp (hs K hk)
    exact ⟨u, hu, fun x hx ↦ Set.ext_iff.mp he ⟨x, hx⟩⟩
  rw [opens]
  constructor
  · intro hp y
    obtain ⟨u, hu, he⟩ := aux _ (compact_column y)
    exact ((opens.mp hu).1 ((he _ (mem_insert _ _)).mpr hp) y).mono fun n hn ↦
      (he _ (Or.inr (mem_range_self n))).mp hn
  · intro n y hy
    obtain ⟨u, hu, he⟩ := aux _ (compact_level n)
    exact ((opens.mp hu).2 n y ((he _ (mem_range_self y)).mpr hy)).mono fun z hz e ↦
      (he _ (mem_range_self z)).mp (hz e)

private theorem no_matching {s : Set Fan} (hs : IsCountablyCompact s)
    {i : ℕ → ℕ} {j : ℕ → Label} (hi : Function.Injective i) (hj : Function.Injective j)
    (h : ∀ n, pt (i n) (j n) ∈ s) : False := by
  let f (n : ℕ) := pt (i n) (j n)
  have ho : IsOpen (range f)ᶜ := by
    rw [opens]
    constructor
    · intro _ b
      refine (((finite_singleton b).preimage hj.injOn).image i).subset ?_
      intro a ha
      obtain ⟨n, hn⟩ := not_not.mp ha
      exact ⟨n, (pt.inj hn).2, (pt.inj hn).1⟩
    · intro a _ _
      refine (((finite_singleton a).preimage hi.injOn).image j).subset ?_
      intro b hb
      obtain ⟨n, hn⟩ := not_not.mp fun h ↦ hb fun _ ↦ h
      exact ⟨n, (pt.inj hn).1, (pt.inj hn).2⟩
  obtain ⟨x, _, hx⟩ := hs.seq_clusterPt f (.of_forall h)
  by_cases hx' : x ∈ range f
  · obtain ⟨n, rfl⟩ := hx'
    have hop : IsOpen (range (pt (i n))) := by
      rw [opens]
      refine ⟨by simp, ?_⟩
      rintro m y ⟨z, hz⟩
      exact .of_forall fun b _ ↦ ⟨b, by rw [(pt.inj hz).1]⟩
    have hfreq := mapClusterPt_iff_frequently.mp hx _ (hop.mem_nhds (mem_range_self (j n)))
    apply hfreq
    filter_upwards [eventually_gt_atTop n] with m hm
    rintro ⟨z, hz⟩
    exact hm.ne (hi (pt.inj hz).1)
  · obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hx _ (ho.mem_nhds hx')).exists
    exact hn (mem_range_self n)

private theorem exists_finite_cover {s : Set Fan} (hs : IsCountablyCompact s) :
    ∃ R : Set ℕ, ∃ C : Set Label, R.Finite ∧ C.Finite ∧
      ∀ i j, pt i j ∈ s → i ∈ R ∨ j ∈ C := by
  by_contra! hn
  let r (x y : ℕ × Label) := x.1 ≠ y.1 ∧ x.2 ≠ y.2
  have : Std.Symm r := ⟨fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists'
    (fun x ↦ pt x.1 x.2 ∈ s) r (by
      intro t _
      obtain ⟨a, b, hm, ha, hb⟩ := hn _ _ (t.finite_toSet.image Prod.fst)
        (t.finite_toSet.image Prod.snd)
      exact ⟨(a, b), hm, fun x hx ↦
        ⟨fun h ↦ ha ⟨x, hx, h⟩, fun h ↦ hb ⟨x, hx, h⟩⟩⟩)
  exact no_matching hs (i := fun n ↦ (f n).1) (j := fun n ↦ (f n).2)
    (Function.injective_iff_pairwise_ne.mpr fun _ _ h ↦ (hr h).1)
    (Function.injective_iff_pairwise_ne.mpr fun _ _ h ↦ (hr h).2) hf

private def permit (n : ℕ) (a : Finset ℕ) : Set Fan :=
  {x | ∀ y : Label, x = pt n y → (y n).val ∈ a}

private theorem open_permit (n : ℕ) (a : Finset ℕ) : IsOpen (permit n a) := by
  rw [opens]
  constructor
  · intro _ y
    refine (finite_singleton n).subset ?_
    intro m hm
    by_contra h
    exact hm fun z e ↦ (h (pt.inj e).1).elim
  · intro m y hy
    refine .of_forall fun z hz w e ↦ ?_
    obtain ⟨rfl, rfl⟩ := pt.inj e
    rw [hz]
    exact hy y rfl

private theorem unused (n : ℕ) (a : Finset ℕ) (ha : a.card ≤ (n + 1) * n) :
    ∃ j : Digit n, j.val ∉ a := by
  obtain ⟨j, hj, h⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (show a.card < (Finset.range ((n + 1) * (n + 1))).card from
      by
        rw [Finset.card_range]
        exact ha.trans_lt (Nat.mul_lt_mul_of_pos_left (by omega) (by omega)))
  exact ⟨⟨j, Finset.mem_range.mp hj⟩, h⟩

private def offer (m : ℕ) : Set (Set Fan) :=
  {u | ∃ n ≥ m, ∃ a : Finset ℕ, a.card ≤ n ∧ u = permit n a}

private theorem covers_offer (m : ℕ) : Covers .compact (offer m) := by
  classical
  intro s hs
  obtain ⟨R, C, hr, hc, h⟩ := exists_finite_cover (IsCompact.isCountablyCompact hs)
  obtain ⟨r, hr'⟩ := hr.bddAbove
  let n := r + 1 + m + hc.toFinset.card
  let a := hc.toFinset.image fun y ↦ (y n).val
  refine ⟨permit n a, ⟨n, by unfold n; omega, a, Finset.card_image_le.trans
    (by unfold n; omega), rfl⟩, ?_⟩
  intro x hx y e
  subst x
  exact Finset.mem_image.mpr ⟨y, hc.mem_toFinset.mpr ((h n y hx).resolve_left
    fun hn ↦ (show r < n by unfold n; omega).not_ge (hr' hn)), rfl⟩

private theorem legal_offer (m : ℕ) : Legal .compact (offer m) := by
  refine ⟨?_, ?_, ?_, covers_offer m⟩
  · obtain ⟨u, hu, _⟩ := covers_offer m ∅ isCompact_empty
    exact ⟨u, hu⟩
  · rintro _ ⟨n, _, a, _, rfl⟩
    exact open_permit n a
  · rintro _ ⟨n, _, a, ha, he⟩
    obtain ⟨j, hj⟩ := unused n a (ha.trans (Nat.le_mul_of_pos_left n (by omega)))
    let y : Label := Function.update default n j
    have h : pt n y ∈ permit n a := he ▸ mem_univ _
    exact hj (by simpa [y] using h y rfl)

/-- When one set is chosen per turn, there is a column missed by every choice. -/
theorem not_kRothberger : ¬ Wins .compact .one .sequence Fan := by
  intro h
  obtain ⟨F, _, hw⟩ := h.out
  obtain ⟨hl, hc⟩ := hw offer legal_offer
  choose u hu using fun m ↦ (show ∃ u, F offer m = {u} from (hl m).2)
  have hmem (m : ℕ) : u m ∈ offer m := (hl m).1 (by rw [hu]; exact mem_singleton _)
  choose n hn a ha he using hmem
  have avoid (k : ℕ) : ∃ j : Digit k, ∀ m, n m = k → j.val ∉ a m := by
    let s := (Finset.range (k + 1)).filter fun m ↦ n m = k
    have hs : (s.biUnion a).card ≤ (k + 1) * k := by
      refine (Finset.card_biUnion_le_card_mul s a k ?_).trans
        (Nat.mul_le_mul_right k (by
          simpa using (Finset.card_filter_le (Finset.range (k + 1)) (fun m ↦ n m = k))))
      exact fun m hm ↦ (ha m).trans (Finset.mem_filter.mp hm).2.le
    obtain ⟨j, hj⟩ := unused k _ hs
    exact ⟨j, fun m hm hj' ↦ hj <| Finset.mem_biUnion.mpr ⟨m, Finset.mem_filter.mpr
      ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le ((hn m).trans hm.le)), hm⟩, hj'⟩⟩
  choose y hy using avoid
  obtain ⟨v, hv, hsub⟩ := hc _ (compact_column y)
  obtain ⟨m, hm⟩ := mem_iUnion.mp hv
  rw [hu, mem_singleton_iff] at hm
  rw [hm, he] at hsub
  exact hy (n m) m rfl (hsub (Or.inr (mem_range_self (n m))) y rfl)

private def hits (u : Set Fan) (n : ℕ) (j : Digit n) :=
  ∃ z : Label, z n = j ∧ pt n z ∈ u

private def safe (u : Set Fan) := {y : Label | ∀ n, hits u n (y n)}

private theorem safe_open {u : Set Fan} (hu : IsOpen u) (hp : tip ∈ u) : IsOpen (safe u) := by
  classical
  let bad := {n | ∃ j, ¬ hits u n j}
  choose! y hy using (show ∀ n ∈ bad, ∃ j, ¬ hits u n j from fun _ h ↦ h)
  have hb : bad.Finite :=
    (eventually_cofinite.mp ((opens.mp hu).1 hp y)).subset fun n hn he ↦ hy n hn ⟨y, rfl, he⟩
  rw [show safe u = ⋂ n ∈ bad, (fun y : Label ↦ y n) ⁻¹' {j | hits u n j} by
    ext z
    simp only [safe, mem_ofPred_eq, mem_iInter, mem_preimage]
    exact ⟨fun h n _ ↦ h n, fun h n ↦ Classical.byContradiction fun hn ↦ hn (h n ⟨z n, hn⟩)⟩]
  exact hb.isOpen_biInter fun n _ ↦ (isOpen_discrete _).preimage (continuous_apply n)

private def errors (u : Set Fan) := {y ∈ safe u | ¬ column y ⊆ u}

private theorem errors_countable {u : Set Fan} (hu : IsOpen u) (hp : tip ∈ u) :
    (errors u).Countable := by
  let B (n : ℕ) (j : Digit n) := {z : Label | z n = j ∧ pt n z ∉ u ∧ hits u n j}
  have hB (n : ℕ) (j : Digit n) : (B n j).Countable := by
    by_cases h : hits u n j
    · obtain ⟨y, rfl, hy⟩ := h
      refine (finite_holes hu n y hy).countable.mono ?_
      exact fun _ hz ↦ ⟨hz.1, hz.2.1⟩
    · exact countable_empty.mono fun _ hz ↦ (h hz.2.2).elim
  refine (countable_iUnion fun n ↦ countable_iUnion (hB n)).mono ?_
  rintro y ⟨hy, hm⟩
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hm
  rcases hx with rfl | ⟨n, rfl⟩
  · exact (hx' hp).elim
  · exact mem_iUnion₂.mpr ⟨n, y n, rfl, hx', hy n⟩

private abbrev Log := ℕ → ℕ → Label

private def required (m : ℕ) (D : Log) : Set Fan :=
  insert tip ((⋃ n ∈ Iic m, range (pt n)) ∪ ⋃ i ∈ Iio m, ⋃ j ∈ Iio m, column (D i j))

private theorem compact_required (m : ℕ) (D : Log) : IsCompact (required m D) := by
  exact (((finite_Iic m).isCompact_biUnion fun n _ ↦ compact_level n).union
    ((finite_Iio m).isCompact_biUnion fun i _ ↦
      (finite_Iio m).isCompact_biUnion fun j _ ↦ compact_column (D i j))).insert _

private abbrev Family := Set (Set Fan)

private def chosen (m : ℕ) (D : Log) (U V : Family) : Prop :=
  V ⊆ U ∧ V.Finite ∧ (∀ u ∈ V, required m D ⊆ u) ∧
  ∀ g : Fin m → Label, ∃ u ∈ V, ∀ i, g i ∈ safe u

private theorem response_exists (m : ℕ) (D : Log) (U : Family) (h : Legal .compact U) :
    ∃ V, chosen m D U V := by
  classical
  choose v hv hsub using fun f : Fin m → Label ↦
    h.2.2.2 _ ((compact_required m D).union (isCompact_iUnion fun i ↦ compact_column (f i)))
  let W (f : Fin m → Label) := ⋂ i, (fun g : Fin m → Label ↦ g i) ⁻¹' safe (v f)
  have ho (f : Fin m → Label) : IsOpen (W f) := by
    have hp : tip ∈ v f := hsub f (Or.inl (mem_insert _ _))
    exact isOpen_iInter_of_finite fun i ↦
      (safe_open (h.2.1 _ (hv f)) hp).preimage (continuous_apply i)
  have hc : univ ⊆ ⋃ f, W f := by
    intro g _
    refine mem_iUnion.mpr ⟨g, mem_iInter.mpr fun i n ↦ ⟨g i, rfl, ?_⟩⟩
    exact hsub g (Or.inr (mem_iUnion.mpr ⟨i, Or.inr (mem_range_self n)⟩))
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover W ho hc
  refine ⟨v '' (t : Set _), image_subset_iff.mpr (fun f _ ↦ hv f), t.finite_toSet.image v,
    ?_, ?_⟩
  · rintro _ ⟨f, _, rfl⟩ x hx
    exact hsub f (Or.inl hx)
  · intro g
    obtain ⟨f, hf, hg⟩ := mem_iUnion₂.mp (ht (mem_univ g))
    exact ⟨v f, mem_image_of_mem _ hf, mem_iInter.mp hg⟩

private theorem move_exists (m : ℕ) (D : Log) (U : Family) :
    ∃ a : Family × (ℕ → Label), Legal .compact U →
      chosen m D U a.1 ∧ ∀ u ∈ a.1, errors u ⊆ range a.2 := by
  classical
  by_cases h : Legal .compact U
  · obtain ⟨V, hv⟩ := response_exists m D U h
    have hc : (⋃ u ∈ V, errors u).Countable := hv.2.1.countable.biUnion fun u hu ↦
      errors_countable (h.2.1 _ (hv.1 hu)) (hv.2.2.1 u hu (mem_insert _ _))
    obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hc
    exact ⟨(V, f), fun _ ↦ ⟨hv, fun u hu _ he ↦ hf (mem_biUnion hu he)⟩⟩
  · exact ⟨default, fun h' ↦ (h h').elim⟩

private def move (m : ℕ) (D : Log) (U : Family) := (move_exists m D U).choose

private def ledger (U : ℕ → Family) : ℕ → Log
  | 0 => default
  | n + 1 =>
    let D := ledger U n
    Function.update D n (move n D (U n)).2

private theorem ledger_agree (U V : ℕ → Family) (m : ℕ) (h : ∀ i < m, U i = V i) :
    ledger U m = ledger V m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [ledger, ih fun i hi ↦ h i (by omega), h m (by omega)]

private theorem ledger_entry (U : ℕ → Family) (i m : ℕ) (h : i < m) :
    ledger U m i = (move i (ledger U i) (U i)).2 := by
  induction m with
  | zero => omega
  | succ m ih =>
    by_cases hi : i = m
    · subst i
      simp [ledger]
    · simpa only [ledger, Function.update_of_ne hi] using ih (by omega)

private def answer (U : ℕ → Family) (m : ℕ) := (move m (ledger U m) (U m)).1

private theorem chosen_answer (U : ℕ → Family) (hU : ∀ m, Legal .compact (U m)) (m : ℕ) :
    chosen m (ledger U m) (U m) (answer U m) :=
  ((move_exists m (ledger U m) (U m)).choose_spec (hU m)).1

private theorem eventual_column (U : ℕ → Family) (hU : ∀ m, Legal .compact (U m)) (y : Label) :
    ∀ᶠ m in atTop, ∀ u ∈ answer U m, y ∈ safe u → column y ⊆ u := by
  by_cases h : ∃ i, ∃ v ∈ answer U i, y ∈ errors v
  · obtain ⟨i, v, hv, hy⟩ := h
    obtain ⟨j, hj⟩ := ((move_exists i (ledger U i) (U i)).choose_spec (hU i)).2 v hv hy
    filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j] with m hi hj'
    intro u hu _ x hx
    apply (chosen_answer U hU m).2.2.1 _ hu
    refine Or.inr (Or.inr (mem_biUnion (show i ∈ Iio m from hi)
      (mem_biUnion (show j ∈ Iio m from hj') ?_)))
    rw [ledger_entry U i m hi, show (move i (ledger U i) (U i)).2 j = y from hj]
    exact hx
  · exact .of_forall fun i v hv hy ↦ Classical.byContradiction fun hn ↦
      h ⟨i, v, hv, hy, hn⟩

private theorem wins_play (U : ℕ → Family) (hU : ∀ m, Legal .compact (U m)) :
    Covers .compact (⋃ m, answer U m) := by
  classical
  intro s hs
  obtain ⟨R, C, hr, hc, h⟩ := exists_finite_cover (IsCompact.isCountablyCompact hs)
  obtain ⟨r, hr'⟩ := hr.bddAbove
  let := hc.fintype
  have hall : ∀ᶠ m in atTop, ∀ y ∈ C, ∀ u ∈ answer U m, y ∈ safe u → column y ⊆ u :=
    (eventually_all_finite hc).mpr fun y _ ↦ eventual_column U hU y
  obtain ⟨m, hm, hm', hm''⟩ := (hall.and ((eventually_ge_atTop r).and
    (eventually_ge_atTop (Fintype.card C)))).exists
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card C ≤ Fintype.card (Fin m) by simpa only [Fintype.card_fin] using hm'')
  let g := Function.extend e (Subtype.val : C → Label) (fun _ ↦ default)
  obtain ⟨u, hu, hg⟩ := (chosen_answer U hU m).2.2.2 g
  have hk := (chosen_answer U hU m).2.2.1 u hu
  refine ⟨u, mem_iUnion.mpr ⟨m, hu⟩, ?_⟩
  intro x hx
  cases x with
  | tip => exact hk (mem_insert _ _)
  | pt n y =>
    rcases h n y hx with hn | hy
    · exact hk (Or.inr (Or.inl (mem_biUnion (show n ∈ Iic m from (hr' hn).trans hm')
        (mem_range_self y))))
    · have hy' : y ∈ safe u := by
        simpa only [g, e.injective.extend_apply] using hg (e ⟨y, hy⟩)
      exact hm y hy u hu hy' (Or.inr (mem_range_self n))

/-- Finite selections defeat every play by keeping track of the countable sets of
exceptions in the rows already met. -/
theorem strategic : Wins .compact .fin .history Fan := by
  constructor
  refine ⟨answer, ?_, fun U hU ↦ ⟨fun n ↦ ⟨(chosen_answer U hU n).1,
    (chosen_answer U hU n).2.1⟩, wins_play U hU⟩⟩
  intro U V m h
  unfold answer
  rw [ledger_agree U V m fun i hi ↦ h i hi.le, h m le_rfl]

end TopologyByExample.CofiniteRows
