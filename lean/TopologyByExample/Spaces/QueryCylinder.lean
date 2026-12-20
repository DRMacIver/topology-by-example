/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLowerCore
public import TopologyByExample.Spaces.QueryCylinderWords

/-!
# A second countable coherent core-compact space without local compactness

Take the finite lower hyperspace of the query cylinder space. Encode a candidate compact
neighbourhood of the singleton root by a table of answers to finite extension tests.
The permanent words never contain a member of the neighbourhood. A persistent positive
answer at a threshold forces the subsequent permanent words to lie above the threshold.
This gives a directed open cover with no single member covering the neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QueryCylinder

open FiniteLower

/-- Nonempty finite sets of labelled words with the lower Vietoris topology. -/
abbrev Space := FiniteLower Point

/-- The extension test. Some member of the family is obtained from permanent words
and high words supported entirely inside a prescribed cylinder. -/
def extendsAt (K : Set Space) (F : Finset Point) (t : ℚ) (U : Set Paths) : Prop :=
  ∃ H ∈ K, ∀ x ∈ H.val, x ∈ F ∨ t < height x ∧ supp x ⊆ U

/-- A code records every test and leaves all the odd bits zero. -/
structure Codes (K : Set Space) (p : Paths) : Prop where
  /-- There are no overrides. -/
  odd : ∀ n, p (2 * n + 1) = false
  /-- Answers along the path are correct for every finite set, including the
  successive states computed on the path itself. -/
  correct : ∀ n F t, p (pos (query p n F t)) = true ↔ extendsAt K F t (PiNat.cylinder p n)

/-- Encode all finite prefixes at once. No fixed point of a coding function is needed. -/
theorem exists_code (K : Set Space) : ∃ p : Paths, Codes K p := by
  classical
  let U : Query → Set Paths := fun q ↦ {z | ∀ i : Fin q.1.1, z i = q.1.2 i}
  let S : Set Query := {q | extendsAt K q.2.1 q.2.2 (U q)}
  let p : Paths := fun i ↦ decide (i ∈ pos '' S)
  refine ⟨p, ?_, ?_⟩
  · intro n
    apply decide_eq_false
    rintro ⟨q, _, h⟩
    unfold pos at h
    omega
  intro n F t
  have hi : Function.Injective pos := by
    intro u v he
    apply (Countable.exists_injective_nat Query).choose_spec
    unfold pos at he
    omega
  have hu : U (query p n F t) = PiNat.cylinder p n := by
    ext z
    exact ⟨fun h ↦ PiNat.mem_cylinder_iff.mpr fun i hi ↦ h ⟨i, hi⟩,
      fun h i ↦ PiNat.mem_cylinder_iff.mp h i i.isLt⟩
  change decide (pos (query p n F t) ∈ pos '' S) = true ↔ _
  rw [decide_eq_true_eq, hi.mem_set_image, ← hu]
  rfl

variable {K : Set Space} {p : Paths}

/-- The current test agrees with the answer at the current finite state. -/
theorem Codes.test_iff (hp : Codes K p) (n : ℕ) (t : ℚ) :
    test p n t = true ↔ extendsAt K (state p n) t (PiNat.cylinder p n) :=
  hp.correct n _ t

private theorem failed_iff {n : ℕ} {i : Fin (n + 1)} :
    i ∈ failed p n (state p n) ↔
      (label i).1 < height (word p n i) ∧ test p n (label i).1 = false := by
  rw [failed, Finset.mem_filter, and_iff_right (Finset.mem_univ _)]
  rfl

/-- A whole batch is safe, since its least failed threshold is below every new word. -/
theorem Codes.not_subset_state (hp : Codes K p) {H : Space} (hH : H ∈ K) (n : ℕ) :
    ¬ H.val ⊆ state p n := by
  induction n with
  | zero =>
    obtain ⟨x, hx⟩ := H.ne
    exact fun h ↦ Finset.notMem_empty x (h hx)
  | succ n ih =>
    intro h
    obtain ⟨x, hx, hn⟩ := Finset.not_subset.mp ih
    rw [state] at h
    obtain ⟨j, hj, _⟩ := Finset.mem_image.mp ((Finset.mem_union.mp (h hx)).resolve_left hn)
    obtain ⟨i, hi, hmin⟩ := (failed p n (state p n)).exists_min_image
      (fun l ↦ (label l).1) ⟨j, hj⟩
    have hf := (failed_iff.mp hi).2
    apply Bool.false_ne_true
    rw [← hf, hp.test_iff]
    refine ⟨H, hH, fun y hy ↦ ?_⟩
    rcases Finset.mem_union.mp (h hy) with hy | hy
    · exact Or.inl hy
    obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hy
    exact Or.inr ⟨(hmin k hk).trans_lt (failed_iff.mp hk).1, supp_word p n k⟩

/-- Eventual success forces all subsequent permanent words above the threshold. -/
theorem Codes.high (hp : Codes K p) {t : ℚ} {n m : ℕ} (hs : persists p t n) (hn : n ≤ m)
    {i : Fin (m + 1)} (hi : i ∈ failed p m (state p m)) : t < height (word p m i) := by
  obtain ⟨hl, hf⟩ := failed_iff.mp hi
  refine lt_of_le_of_lt (le_of_not_gt fun he ↦ ?_) hl
  obtain ⟨H, hH, h⟩ := (hp.test_iff m t).mp (hs m hn)
  apply Bool.false_ne_true
  rw [← hf, hp.test_iff]
  refine ⟨H, hH, fun x hx ↦ (h x hx).imp_right ?_⟩
  exact fun hy ↦ ⟨he.trans hy.1, hy.2⟩

/-- A neighbourhood of the singleton root guarantees at least one persistent threshold,
strictly above the root. -/
theorem Codes.above_root (hp : Codes K p) (hk : K ∈ 𝓝 (one root)) :
    ∃ t, height root < t ∧ ∃ n, persists p t n := by
  obtain ⟨U, hU, ho, hu⟩ := mem_nhds_iff.mp (cont_one.continuousAt hk)
  obtain ⟨_, ⟨V, b, F, rfl⟩, hv, hs⟩ := basis.exists_subset_of_mem_open hu ho
  obtain ⟨d, hd⟩ := bound_depth F
  obtain ⟨t, ht, hb⟩ := exists_between hv.2.1
  obtain ⟨q, htq, hqb⟩ := exists_between hb
  obtain ⟨k, he⟩ := label_surjective (t, q, b)
  refine ⟨t, ht, max k (d + 1), fun n hn ↦ (hp.test_iff n t).mpr ?_⟩
  let i : Fin (n + 1) := ⟨k, by omega⟩
  have hh : height (word p n i) = q := congrArg (fun z ↦ z.2.1) he
  refine ⟨one (word p n i), hU (hs ?_), ?_⟩
  · refine ⟨fun z _ ↦ hv.1 (root_supp z), hh.trans_lt hqb, fun h ↦ ?_⟩
    have : n ≤ d := hd _ h
    omega
  intro x hx
  obtain rfl := Finset.mem_singleton.mp hx
  exact Or.inr ⟨htq.trans_eq hh.symm, supp_word _ _ _⟩

/-- Words kept permanently on the path. -/
def permanent (p : Paths) : Set Point :=
  {x | ∃ n i, i ∈ failed p n (state p n) ∧ word p n i = x}

private theorem state_sub (n : ℕ) : (state p n : Set Point) ⊆ permanent p := by
  induction n with
  | zero => simp only [state, Finset.coe_empty, empty_subset]
  | succ n ih =>
    intro x hx
    rw [state] at hx
    rcases Finset.mem_union.mp hx with h | h
    · exact ih h
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp h
    exact ⟨n, i, hi, rfl⟩

private theorem mem_state {n : ℕ} {x : Point} (hx : x ∈ permanent p) (hn : x.depth < n) :
    x ∈ state p n := by
  obtain ⟨m, i, hi, rfl⟩ := hx
  have hm : Monotone (state p) := monotone_nat_of_le_succ fun k ↦ by
    rw [state]
    exact Finset.subset_union_left
  apply hm (show m + 1 ≤ n from hn)
  rw [state]
  exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ hi)

/-- Each member of the family retains a nonpermanent word. -/
theorem Codes.exits (hp : Codes K p) {H : Space} (hH : H ∈ K) :
    ∃ x ∈ H.val, x ∉ permanent p := by
  obtain ⟨n, hn⟩ := bound_depth H.val
  obtain ⟨x, hx, he⟩ := Finset.not_subset.mp (hp.not_subset_state hH (n + 1))
  exact ⟨x, hx, fun h ↦ he (mem_state h (Nat.lt_succ_of_le (hn _ hx)))⟩

/-- A persistent threshold together with a late stage. -/
structure Cut (p : Paths) where
  /-- Threshold of the cut. -/
  t : ℚ
  /-- The cylinder depth. -/
  n : ℕ
  /-- All tests pass from this stage onwards. -/
  passes : persists p t n

/-- A cut omits permanent words and all sufficiently high words whose supports meet
the cylinder. -/
def Cut.region (c : Cut p) : Set Point :=
  {x | x ∉ permanent p ∧ (height x < c.t ∨ supp x ⊆ (PiNat.cylinder p c.n)ᶜ)}

private theorem avoid_late (hp : Codes K p) (c : Cut p) (x : Point)
    (hx : x ∉ state p c.n)
    (h : height x < c.t ∨ supp x ⊆ (PiNat.cylinder p c.n)ᶜ) : x ∉ permanent p := by
  intro he
  have hn := le_of_not_gt fun h ↦ hx (mem_state he h)
  obtain ⟨m, i, hi, rfl⟩ := he
  have hm : p ∈ supp (word p m i) :=
    ⟨fun _ ↦ rfl, Or.inr (Or.inr (Or.inl (failed_iff.mp hi)))⟩
  exact h.elim (hp.high c.passes hn hi).not_gt
    (fun h' ↦ h' hm (PiNat.self_mem_cylinder p c.n))

/-- Removing all permanent words amounts to only finitely many deletions here. -/
theorem Codes.open_region (hp : Codes K p) (c : Cut p) : IsOpen c.region := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨hx, h | h⟩
  · refine ⟨_, ?_, open_basic ⊤ c.t (state p c.n), subset_univ _, h,
      fun he ↦ hx (state_sub c.n he)⟩
    exact fun y hy ↦ ⟨avoid_late hp c y hy.2.2 (Or.inl hy.2.1), Or.inl hy.2.1⟩
  let U : Clopens Paths := ⟨_, (clopen_cyl p c.n).compl⟩
  refine ⟨_, ?_, open_basic U (height x + 1) (state p c.n), h, lt_add_one _,
    fun he ↦ hx (state_sub c.n he)⟩
  exact fun y hy ↦ ⟨avoid_late hp c y hy.2.2 (Or.inr hy.1), Or.inr hy.1⟩

/-- Simultaneous increase of the two parameters enlarges the region. -/
theorem Cut.mono {c d : Cut p} (ht : c.t ≤ d.t) (hn : c.n ≤ d.n) : c.region ⊆ d.region :=
  fun _ h ↦ ⟨h.1, h.2.imp (fun he ↦ he.trans_le ht)
    fun he ↦ he.trans (compl_subset_compl.mpr (PiNat.cylinder_anti p hn))⟩

/-- Taking maxima gives a common enlargement. -/
theorem directed_hits (p : Paths) : Directed (· ⊆ ·) (fun c : Cut p ↦ hit c.region) := by
  intro c d
  have hs : persists p (max c.t d.t) (max c.n d.n) := by
    intro m hm
    rcases max_choice c.t d.t with he | he
    · rw [he]
      exact c.passes m ((le_max_left _ _).trans hm)
    rw [he]
    exact d.passes m ((le_max_right _ _).trans hm)
  let e : Cut p := ⟨_, _, hs⟩
  have hc : c.region ⊆ e.region := Cut.mono (le_max_left _ _) (le_max_left _ _)
  have hd : d.region ⊆ e.region := Cut.mono (le_max_right _ _) (le_max_right _ _)
  refine ⟨e, ?_, ?_⟩
  · rintro H ⟨x, hx, hy⟩
    exact ⟨x, hx, hc hy⟩
  rintro H ⟨x, hx, hy⟩
  exact ⟨x, hx, hd hy⟩

/-- A supported nonpermanent word has a persistent threshold above it. -/
theorem Codes.higher (hp : Codes K p) (hk : K ∈ 𝓝 (one root)) {x : Point}
    (hx : x ∉ permanent p) (hs : p ∈ supp x) : ∃ c : Cut p, height x < c.t := by
  rcases hs.2 with hz | ho | hf | ⟨ht, hn⟩
  · obtain ⟨t, ht, n, hn⟩ := hp.above_root hk
    have he : x = root := by
      obtain ⟨n, w, i⟩ := x
      change n = 0 at hz
      subst n
      exact congrArg₂ (Point.mk 0) (Subsingleton.elim _ _)
        (Fin.ext (by omega))
    exact ⟨⟨t, n, hn⟩, he.symm ▸ ht⟩
  · exact (Bool.false_ne_true ((hp.odd _).symm.trans ho)).elim
  · apply (hx ?_).elim
    exact ⟨x.depth, x.idx, failed_iff.mpr hf,
      congrArg₂ (Point.mk x.depth) (funext hs.1) rfl⟩
  exact ⟨⟨_, _, hn⟩, ht⟩

/-- The cuts hit every member of the neighbourhood. -/
theorem Codes.cover (hp : Codes K p) (hk : K ∈ 𝓝 (one root)) :
    K ⊆ ⋃ c : Cut p, hit c.region := by
  intro H hH
  obtain ⟨x, hx, he⟩ := hp.exits hH
  by_cases hs : p ∈ supp x
  · obtain ⟨c, hc⟩ := hp.higher hk he hs
    exact mem_iUnion.mpr ⟨c, x, hx, he, Or.inl hc⟩
  obtain ⟨m, hm⟩ := exists_cyl (closed_supp x).isOpen_compl
    (show p ∈ (supp x)ᶜ from hs)
  obtain ⟨t, _, n, hn⟩ := hp.above_root hk
  let c : Cut p := ⟨t, max m n, fun k hk ↦ hn k ((le_max_right _ _).trans hk)⟩
  refine mem_iUnion.mpr ⟨c, x, hx, he, Or.inr ?_⟩
  exact fun z hz hc ↦ hm (PiNat.cylinder_anti p (le_max_left m n) hc) hz

/-- A positive test at the depth of a cut witnesses that this single cut does not cover. -/
theorem Codes.misses (hp : Codes K p) (c : Cut p) : ¬ K ⊆ hit c.region := by
  intro h
  obtain ⟨H, hH, he⟩ := (hp.test_iff _ _).mp (c.passes c.n le_rfl)
  obtain ⟨x, hx, hn, hs⟩ := h hH
  obtain ⟨ht, hu⟩ := (he x hx).resolve_left fun h' ↦ hn (state_sub _ h')
  obtain ⟨q, hq⟩ := supp_nonempty x
  exact (hs.resolve_left ht.not_gt) hq (hu hq)

/-- The singleton root has no compact neighbourhood. -/
theorem not_compact_nhds (hk : K ∈ 𝓝 (one root)) : ¬ IsCompact K := by
  intro hc
  obtain ⟨p, hp⟩ := exists_code K
  obtain ⟨t, _, n, hn⟩ := hp.above_root hk
  have : Nonempty (Cut p) := ⟨⟨t, n, hn⟩⟩
  obtain ⟨c, he⟩ := hc.elim_directed_cover (fun c : Cut p ↦ hit c.region)
    (fun c ↦ open_hit (hp.open_region c)) (hp.cover hk) (directed_hits p)
  exact hp.misses c he

/-- Even weak local compactness fails. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds (one root)
  exact not_compact_nhds hk hc

/-- The example is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace Space :=
  fun _ ↦ not_weaklyLocallyCompactSpace inferInstance

/-- The example is not compact. -/
theorem not_compactSpace : ¬ CompactSpace Space :=
  fun _ ↦ not_weaklyLocallyCompactSpace inferInstance

/-- The example does not carry the Scott topology of its specialization order. -/
theorem not_scottTopologySpace : ¬ ScottTopologySpace Space := by
  intro h
  have : DiscreteTopology Point := discrete_of_scott
  exact not_locallyCompactSpace inferInstance

/-- Directed completeness fails. -/
theorem not_dSpace : ¬ DSpace Space := FiniteLower.not_dSpace

/-- The example is not Baire. -/
theorem not_baireSpace : ¬ BaireSpace Space := FiniteLower.not_baireSpace

/-- Countable second countable coherent core-compact Tᴅ spaces can lack compact
neighbourhoods, even when their specialization order admits a continuous binary join. -/
theorem exists_counterexample : ∃ Y : Type, ∃ _ : TopologicalSpace Y,
    Countable Y ∧ SecondCountableTopology Y ∧ TDSpace Y ∧ CoherentSpace Y ∧
    CoreCompactSpace Y ∧ ¬ WeaklyLocallyCompactSpace Y :=
  ⟨Space, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, not_weaklyLocallyCompactSpace⟩

end TopologyByExample.QueryCylinder
