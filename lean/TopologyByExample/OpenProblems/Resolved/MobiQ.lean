/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.Spaces.CompactHausdorffBatch7GruenhageNyikos
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.SparseTwin012
import Mathlib.Topology.MetricSpace.Gluing
import TopologyByExample.Theorems.TinyBundle004

/-!
# A second-generation scattered MOBI₄ space from a Q-set

Use principal points indexed by an uncountable Q-set, and attach
clopen convergent sequences carrying labels in this set. Large heights
force small diameters in the label space. This allows closed exhaustions
of sets of labels to be used to separate closed sets.

The first map is from a disjoint union of principal neighbourhoods
and has finite fibres. The second map collapses the clopen sequences.
The resulting normal space is not metacompact. This gives the negative
consistency directions for TBE-OP-2663, TBE-OP-3059 and TBE-OP-4315.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.MobiQ

open Set Topology TopologicalSpace Opit1MobiOrderedCpMauldin
open Cardinal hiding univ

private abbrev K := OnePoint ℕ

private structure Table (D : Set ℝ) where
  label : K → D
  cont : Continuous label
  bound : ℕ
  small : ∀ i j, dist (label i) (label j) < 1 / ((bound : ℝ) + 1)

variable {D : Set ℝ}

private def hit (t : Table D) (r : D) (m : ℕ) (i : K) : Prop :=
  t.label i = r ∧ m ≤ t.bound

/-- No choice of principal neighbourhoods can exclude simultaneous
hits at infinitely many different labels in a single table. -/
private theorem simultaneous (hu : #D = ℵ₁) (G : D → ℕ) :
    ∃ t : Table D, {r | ∃ i, hit t r (G r) i}.Infinite := by
  have hex : ∃ n, ¬ {r | G r = n}.Countable := by
    by_contra! hn
    have hc : (univ : Set D).Countable := by
      exact (countable_iUnion hn).mono fun r _ ↦ mem_iUnion.mpr ⟨G r, rfl⟩
    have hl := le_aleph0_iff_set_countable.mpr hc
    rw [mk_univ, hu] at hl
    exact aleph0_lt_aleph_one.not_ge hl
  obtain ⟨n, hn⟩ := hex
  let S := {r | G r = n}
  have hnd : ¬ IsDiscrete S := fun hd ↦ hn (IsLindelof.of_coe.countable_of_isDiscrete hd)
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hnd
  push Not at hnd
  obtain ⟨b, hb, he⟩ := hnd
  let ε := 1 / ((n : ℝ) + 1)
  have hp : 0 < ε / 2 := by unfold ε; positivity
  have hcl : b ∈ closure ((S \ {b}) ∩ Metric.ball b (ε / 2)) := by
    apply mem_closure_iff.mpr
    intro U hu hbu
    by_contra h
    apply he (U ∩ Metric.ball b (ε / 2)) (hu.inter Metric.isOpen_ball)
    apply Subset.antisymm
    · rintro a ⟨⟨hau, ha⟩, has⟩
      exact by_contra fun e ↦ h ⟨a, hau, ⟨has, e⟩, ha⟩
    exact singleton_subset_iff.mpr ⟨⟨hbu, Metric.mem_ball_self hp⟩, hb⟩
  obtain ⟨f, hf, hl⟩ := mem_closure_iff_seq_limit.mp hcl
  have hi : (range f).Infinite := by
    intro h
    obtain ⟨k, hk⟩ := h.isClosed.mem_of_tendsto hl (.of_forall fun k ↦ mem_range_self k)
    exact (hf k).1.2 hk
  let l : K → D := fun i ↦ Option.elim i b f
  have ht : Continuous l := (OnePoint.continuous_iff_from_nat _).mpr hl
  have hd (i : K) : dist (l i) b < ε / 2 := by
    induction i using OnePoint.rec
    · exact Metric.mem_ball.mp (Metric.mem_ball_self (x := b) hp)
    exact Metric.mem_ball.mp (hf _).2
  have hs (i j : K) : dist (l i) (l j) < ε := by
    have h := add_lt_add (hd i) (hd j)
    rw [add_halves] at h
    exact (dist_triangle_right _ _ _).trans_lt h
  refine ⟨⟨l, ht, n, hs⟩, hi.mono ?_⟩
  rintro _ ⟨k, rfl⟩
  exact ⟨k, rfl, (show G (f k) = n from (hf k).1.1).le⟩

section Spaces

variable {B : Type} (p : K → B)

/-- Each table gives a copy of B. Use the identity on the convergent
sequence in the source and a constant map to a singleton in the target. -/
private inductive Points (D : Set ℝ) (p : K → B)
  | principal (r : D)
  | row (t : Table D) (x : B)

open Points

private def part (t : Table D) (r : D) (F : ℕ) : Set B :=
  {x | hit t r F ∞ ∨ ∃ i, hit t r F i ∧ p i = x}

private theorem part_hit {t : Table D} {r : D} {F : ℕ} {x : B}
    (hx : x ∈ part p t r F) : ∃ i, hit t r F i := by
  rcases hx with h | ⟨i, hi, -⟩
  · exact ⟨∞, h⟩
  exact ⟨i, hi⟩

private theorem part_mono (t : Table D) (r : D) {F G : ℕ} (h : F ≤ G) :
    part p t r G ⊆ part p t r F := by
  have e (i : K) (hi : hit t r G i) : hit t r F i := ⟨hi.1, h.trans hi.2⟩
  rintro x (hs | ⟨i, hi, rfl⟩)
  · exact .inl (e ∞ hs)
  exact .inr ⟨i, e i hi, rfl⟩

private theorem large_demand (D : Set ℝ) (n : ℕ) :
    ∃ F : ℕ, ∀ t : Table D, t.bound ≤ n → ∀ r : D, part p t r F = ∅ := by
  refine ⟨n + 1, fun t ht r ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := part_hit p hx
  exact Nat.not_succ_le_self n (hi.2.trans ht)

variable [TopologicalSpace B]

private instance : TopologicalSpace (Points D p) where
  IsOpen U := (∀ t, IsOpen (row t ⁻¹' U)) ∧
    ∀ r, principal r ∈ U → ∃ F : ℕ, ∀ t, part p t r F ⊆ row t ⁻¹' U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun t ↦ (hu.1 t).inter (hv.1 t), ?_⟩
    rintro r ⟨hr, hs⟩
    obtain ⟨F, hf⟩ := hu.2 r hr
    obtain ⟨G, hg⟩ := hv.2 r hs
    exact ⟨max F G, fun t _ hx ↦ ⟨hf t (part_mono p _ _ (le_max_left _ _) hx),
      hg t (part_mono p _ _ (le_max_right _ _) hx)⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun t ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).1 t
    intro r hr
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hr
    obtain ⟨F, hf⟩ := (hs _ hu).2 r h
    exact ⟨F, fun t _ hx ↦ mem_sUnion_of_mem (hf t hx) hu⟩

private theorem open_iff {U : Set (Points D p)} :
    IsOpen U ↔ (∀ t, IsOpen (row t ⁻¹' U)) ∧
      ∀ r, principal r ∈ U → ∃ F : ℕ, ∀ t, part p t r F ⊆ row t ⁻¹' U :=
  Iff.rfl

private theorem row_continuous (t : Table D) : Continuous (row (p := p) t) :=
  continuous_def.mpr fun _ h ↦ ((open_iff p).mp h).1 t

private theorem row_open (t : Table D) : IsOpenMap (row (p := p) t) := by
  intro U hu
  apply (open_iff p).mpr
  refine ⟨fun t' ↦ ?_, ?_⟩
  · by_cases h : t' = t
    · subst t'
      have hi : Function.Injective (row (p := p) t) := fun _ _ e ↦ (row.inj e).2
      rwa [preimage_image_eq _ hi]
    have he : row t' ⁻¹' (row (p := p) t '' U) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro _ ⟨_, -, e⟩
      exact h (row.inj e).1.symm
    rw [he]
    exact isOpen_empty
  rintro _ ⟨_, -, e⟩
  exact nomatch e

/-- A basic neighbourhood contains only one principal point. -/
private def basic (r : D) (F : ℕ) : Set (Points D p) :=
  {z | match z with
    | .principal s => s = r
    | .row t x => x ∈ part p t r F}

private theorem open_basic (hp : IsOpenMap p) (r : D) (F : ℕ) :
    IsOpen (basic p r F) := by
  apply (open_iff p).mpr
  refine ⟨fun t ↦ ?_, fun s hs ↦ ?_⟩
  · change IsOpen (part p t r F)
    by_cases h : hit t r F ∞
    · rw [show part p t r F = univ from eq_univ_of_forall fun _ ↦ Or.inl h]
      exact isOpen_univ
    have he : part p t r F = p '' {i | hit t r F i} := by
      ext x
      exact or_iff_right h
    rw [he]
    exact hp _ ((OnePoint.isOpen_iff_of_notMem h).mpr (isOpen_discrete _))
  obtain rfl : s = r := hs
  exact ⟨F, fun _ ↦ Subset.rfl⟩

private instance t1 [T1Space B] : T1Space (Points D p) where
  t1 z := by
    apply isOpen_compl_iff.mp
    apply (open_iff p).mpr
    cases z with
    | principal r =>
      have h (t : Table D) : row t ⁻¹' ({principal (p := p) r}ᶜ) = univ :=
        eq_univ_of_forall fun y e ↦ nomatch (show row (p := p) t y = principal r from e)
      exact ⟨fun t ↦ by rw [h]; exact isOpen_univ,
        fun _ _ ↦ ⟨0, fun t ↦ by rw [h]; exact subset_univ _⟩⟩
    | row t x =>
      refine ⟨fun s ↦ ?_, ?_⟩
      · change IsOpen {y : B | row (p := p) s y ≠ row t x}
        by_cases h : s = t
        · subst s
          simp only [ne_eq, row.injEq, true_and]
          exact (isClosed_singleton (x := x)).isOpen_compl
        simp [h]
      obtain ⟨F, hf⟩ := large_demand p D t.bound
      intro r _
      refine ⟨F, fun s y hy h ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := row.inj (show row (p := p) s y = row t x from h)
      rw [hf _ le_rfl] at hy
      exact hy

end Spaces

private def QSet (D : Set ℝ) : Prop :=
  ∀ S : Set D, ∃ F : ℕ → Set D, (∀ k, IsClosed (F k)) ∧ S = ⋃ k, F k

namespace Separation

open Points

/-- A closed exhaustion respecting the original demands on a side. -/
private structure Layers (A : Set D) (G : D → ℕ) where
  stage : ℕ → Set D
  closed : ∀ n, IsClosed (stage n)
  mono : Monotone stage
  bound : ∀ n r, r ∈ stage n → r ∈ A ∧ G r ≤ n
  cover : ∀ r ∈ A, ∃ n, r ∈ stage n

private def layers (hQ : QSet D) (A : Set D) (G : D → ℕ) : Layers A G := by
  choose F hc hf using fun k ↦ hQ {r ∈ A | G r = k}
  refine ⟨fun n ↦ ⋃ k ≤ n, ⋃ j ≤ n, F k j, ?_, ?_, ?_, ?_⟩
  · exact fun n ↦ (finite_Iic n).isClosed_biUnion fun k _ ↦
      (finite_Iic n).isClosed_biUnion fun j _ ↦ hc k j
  · intro m n h r hr
    obtain ⟨k, hk, ht⟩ := mem_iUnion₂.mp hr
    obtain ⟨j, hj, hr⟩ := mem_iUnion₂.mp ht
    exact mem_iUnion₂.mpr ⟨k, hk.trans h, mem_iUnion₂.mpr ⟨j, hj.trans h, hr⟩⟩
  · intro n r hr
    obtain ⟨k, hk, ht⟩ := mem_iUnion₂.mp hr
    obtain ⟨j, _, hr⟩ := mem_iUnion₂.mp ht
    have he : r ∈ A ∧ G r = k := (hf k).ge (mem_iUnion.mpr ⟨j, hr⟩)
    exact ⟨he.1, he.2.le.trans hk⟩
  intro r hr
  obtain ⟨j, hj⟩ := mem_iUnion.mp ((hf (G r)).le (show r ∈ A ∧ G r = G r from ⟨hr, rfl⟩))
  exact ⟨max (G r) j, mem_iUnion₂.mpr ⟨_, le_max_left _ _,
    mem_iUnion₂.mpr ⟨_, le_max_right _ _, hj⟩⟩⟩

variable {A E : Set D} {G : D → ℕ}

private def Good (L : Layers A G) (M : Layers E G) (r : D) (b : ℕ) : Prop :=
  ∃ i ≤ b, r ∈ L.stage i ∧ ∀ s ∈ M.stage i, 1 / ((b : ℝ) + 1) ≤ dist r s

private theorem exists_good (L : Layers A G) (M : Layers E G) (ha : Disjoint A E)
    (r : D) (hr : r ∈ A) : ∃ b, Good L M r b := by
  obtain ⟨i, hi⟩ := L.cover r hr
  have hm : r ∉ M.stage i := fun h ↦ disjoint_left.mp ha hr (M.bound _ _ h).1
  obtain ⟨ε, hp, hs⟩ := Metric.isOpen_iff.mp (M.closed i).isOpen_compl r hm
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hp
  refine ⟨max k i, i, le_max_right _ _, hi, fun s h ↦ ?_⟩
  have he : ε ≤ dist r s := le_of_not_gt fun ht ↦
    hs (Metric.mem_ball.mpr ((dist_comm s r).trans_lt ht)) h
  exact (one_div_le_one_div_of_le (by positivity)
    (add_le_add_left (Nat.cast_le.mpr (le_max_left k i)) _)).trans (hk.le.trans he)

/-- A single table cannot meet two opposite new demands. Compare the
stages witnessing the labels, and use the ball at the later one. -/
private theorem incompatible {L : Layers A G} {M : Layers E G}
    {r s : D} {a b : ℕ} {t : Table D} {u v : K}
    (hr : Good L M r a) (hs : Good M L s b) (hu : hit t r a u) (hv : hit t s b v) :
    False := by
  obtain ⟨i, _, hi, hri⟩ := hr
  obtain ⟨j, _, hj, hsj⟩ := hs
  have h (m : ℕ) (hm : m ≤ t.bound) : dist r s < 1 / ((m : ℝ) + 1) := by
    rw [← hu.1, ← hv.1]
    exact (t.small _ _).trans_le (one_div_le_one_div_of_le (by positivity)
      (add_le_add_left (Nat.cast_le.mpr hm) _))
  rcases le_total i j with he | he
  · exact (h b hv.2).not_ge ((hsj _ (L.mono he hi)).trans_eq (dist_comm _ _))
  exact (h a hu.2).not_ge (hri _ (M.mono he hj))

variable {B : Type} (p : K → B)

/-- Union of the selected traces at a given table. -/
private def traces (t : Table D) (A : Set D) (H : D → ℕ) : Set B :=
  {x | ∃ r ∈ A, x ∈ part p t r (H r)}

private theorem bounded {L : Layers A G} {M : Layers E G} {r : D} {b : ℕ}
    (h : Good L M r b) : G r ≤ b := by
  obtain ⟨_, hi, hr, -⟩ := h
  exact (L.bound _ _ hr).2.trans hi

/-- Infinitely many selected rows force the final label into the same
closed stage, thereby satisfying its original demand. -/
private theorem trigger {L : Layers A G} {M : Layers E G} {H : D → ℕ}
    {t : Table D} (hg : ∀ r ∈ A, Good L M r (H r))
    (h : (traces p t A H).Infinite) : ∃ r ∈ A, hit t r (G r) ∞ := by
  by_contra! hn
  let S := t.label ⁻¹' L.stage t.bound
  have hlim : ∞ ∉ S := by
    intro hs
    obtain ⟨ha, hi⟩ := L.bound _ _ hs
    exact hn _ ha ⟨rfl, hi⟩
  have hc := ((OnePoint.isClosed_iff_of_notMem hlim).mp
    ((L.closed t.bound).preimage t.cont)).2
  have hf : S.Finite := by
    apply ((isCompact_iff_finite.mp hc).image (OnePoint.some : ℕ → K)).subset
    intro i hi
    induction i using OnePoint.rec
    · exact (hlim hi).elim
    exact ⟨_, hi, rfl⟩
  apply h
  apply (hf.image p).subset
  rintro x ⟨r, hr, he | ⟨i, hi, hix⟩⟩
  · exact (hn r hr ⟨he.1, (bounded (hg r hr)).trans he.2⟩).elim
  obtain ⟨j, hj, hrj, -⟩ := hg r hr
  refine ⟨i, ?_, hix⟩
  change t.label i ∈ L.stage t.bound
  rw [hi.1]
  exact L.mono (hj.trans hi.2) hrj

variable [TopologicalSpace B]

private theorem trace_disjoint [T1Space B] {C : Set (Points D p)}
    {L : Layers A G} {M : Layers E G} {H : D → ℕ}
    (hg : ∀ r ∈ A, Good L M r (H r))
    (havoid : ∀ r ∈ A, ∀ t, part p t r (G r) ⊆ row t ⁻¹' Cᶜ) (t : Table D) :
    Disjoint (closure (traces p t A H)) (row t ⁻¹' C) := by
  rcases (traces p t A H).finite_or_infinite with h | h
  · rw [h.isClosed.closure_eq]
    apply disjoint_left.mpr
    rintro x ⟨r, hr, hx⟩
    exact havoid r hr _ (part_mono p _ _ (bounded (hg r hr)) hx)
  obtain ⟨r, hr, h⟩ := trigger p hg h
  exact disjoint_left.mpr fun x _ ↦ havoid r hr t (show x ∈ part p t r (G r) from Or.inl h)

private theorem separate_traces {L : Layers A G} {M : Layers E G} {H : D → ℕ}
    (hg : ∀ r ∈ A, Good L M r (H r)) (hg' : ∀ s ∈ E, Good M L s (H s)) (t : Table D) :
    Disjoint (closure (traces p t A H)) (closure (traces p t E H)) := by
  by_cases h : (traces p t A H).Nonempty
  · obtain ⟨_, r, hr, hx⟩ := h
    obtain ⟨i, hi⟩ := part_hit p hx
    have he : traces p t E H = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro _ ⟨s, hs, hy⟩
      obtain ⟨j, hj⟩ := part_hit p hy
      exact incompatible (hg r hr) (hg' s hs) hi hj
    simp [he]
  simp [not_nonempty_iff_eq_empty.mp h]

private def assemble (A : Set D) (U : Table D → Set B) : Set (Points D p) :=
  {z | match z with
    | .principal r => r ∈ A
    | .row t x => x ∈ U t}

private theorem assemble_open (A : Set D) (H : D → ℕ) (U : Table D → Set B)
    (hu : ∀ t, IsOpen (U t)) (he : ∀ t, traces p t A H ⊆ U t) :
    IsOpen (assemble p A U) := by
  refine (open_iff p).mpr ⟨hu, fun r hr ↦ ⟨H r, ?_⟩⟩
  exact fun t _ hx ↦ he t ⟨r, hr, hx⟩

/-- Separate the principal points by raised demands and complete the
separation on the clopen tables. -/
private theorem normal [T1Space B] [NormalSpace B] (hQ : QSet D) :
    NormalSpace (Points D p) := by
  constructor
  intro C F hc hf hcf
  let A := principal ⁻¹' C
  have need (r : D) : ∃ m : ℕ,
      (r ∈ A → ∀ t, part p t r m ⊆ row t ⁻¹' Fᶜ) ∧
      (r ∈ Aᶜ → ∀ t, part p t r m ⊆ row t ⁻¹' Cᶜ) := by
    by_cases h : r ∈ A
    · obtain ⟨m, hm⟩ := ((open_iff p).mp hf.isOpen_compl).2 r (disjoint_left.mp hcf h)
      exact ⟨m, fun _ ↦ hm, fun hr ↦ (hr h).elim⟩
    obtain ⟨m, hm⟩ := ((open_iff p).mp hc.isOpen_compl).2 r h
    exact ⟨m, fun hr ↦ (h hr).elim, fun _ ↦ hm⟩
  choose G hg hg' using need
  let L := layers hQ A G
  let M := layers hQ Aᶜ G
  have raise (r : D) : ∃ b, (r ∈ A → Good L M r b) ∧ (r ∈ Aᶜ → Good M L r b) := by
    by_cases h : r ∈ A
    · obtain ⟨b, hb⟩ := exists_good L M disjoint_compl_right r h
      exact ⟨b, fun _ ↦ hb, fun hr ↦ (hr h).elim⟩
    obtain ⟨b, hb⟩ := exists_good M L disjoint_compl_left r h
    exact ⟨b, fun hr ↦ (h hr).elim, fun _ ↦ hb⟩
  choose H hh hh' using raise
  have sep (t : Table D) :
      SeparatedNhds ((row t ⁻¹' C) ∪ closure (traces p t A H))
        ((row t ⁻¹' F) ∪ closure (traces p t Aᶜ H)) := by
    apply normal_separation ((hc.preimage (row_continuous p t)).union isClosed_closure)
      ((hf.preimage (row_continuous p t)).union isClosed_closure)
    rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    exact ⟨⟨hcf.preimage _, (trace_disjoint p hh' hg' t).symm⟩,
      trace_disjoint p hh hg t, separate_traces p hh hh' t⟩
  choose U V hu hv hU hV hdis using sep
  refine ⟨_, _, assemble_open p A H U hu (fun t _ h ↦ hU t (Or.inr (subset_closure h))),
    assemble_open p Aᶜ H V hv (fun t _ h ↦ hV t (Or.inr (subset_closure h))), ?_, ?_,
    disjoint_left.mpr ?_⟩
  · rintro (r | ⟨t, x⟩) hx
    · exact hx
    exact hU _ (Or.inl hx)
  · rintro (r | ⟨t, x⟩) hx
    · exact disjoint_right.mp hcf hx
    exact hV _ (Or.inl hx)
  rintro (r | ⟨t, x⟩) h k
  · exact k h
  exact disjoint_left.mp (hdis t) h k

end Separation

open Points

private abbrev X (D : Set ℝ) := Points D (id : K → K)
private abbrev Y (D : Set ℝ) := Points D (fun _ : K ↦ ())

section Source

private theorem isolated {i : K} (hi : i ≠ ∞) (t : Table D) :
    IsOpen ({row t i} : Set (X D)) := by
  rw [← image_singleton]
  exact row_open _ _ _ ((OnePoint.isOpen_iff_of_notMem (Ne.symm hi)).mpr (isOpen_discrete _))

private theorem height (D : Set ℝ) :
    iteratedDerivedSet (univ : Set (X D)) (3 : Ordinal.{0}) = ∅ := by
  let I := (univ : Set (X D))
  have first (t : Table D) (i : K) (hi : row t i ∈ relDerivedSet I) : i = ∞ := by
    by_contra h
    obtain ⟨y, ⟨hy, -⟩, hn⟩ := accPt_iff_nhds.mp hi.1 _
      ((isolated h t).mem_nhds (mem_singleton _))
    exact hn hy
  have second {x : X D} (hx : x ∈ relDerivedSet (relDerivedSet I)) : x ∈ range principal := by
    cases x with
    | principal r => exact mem_range_self _
    | row t i =>
      obtain ⟨y, ⟨⟨j, rfl⟩, hy⟩, hn⟩ := accPt_iff_nhds.mp hx.1 _
        ((row_open id t).isOpen_range.mem_nhds (mem_range_self i))
      exact (hn (congrArg (row t) ((first _ _ hy).trans (first _ _ hx.2).symm))).elim
  rw [show (3 : Ordinal.{0}) = 0 + 1 + 1 + 1 by norm_num, iteratedDerivedSet_succ,
    iteratedDerivedSet_succ, iteratedDerivedSet_succ, iteratedDerivedSet_zero]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨r, rfl⟩ := second hx.2
  obtain ⟨y, ⟨hy, h⟩, hn⟩ := accPt_iff_nhds.mp hx.1 _
    ((open_basic id IsOpenMap.id r 0).mem_nhds (show principal r ∈ basic id r 0 by rfl))
  obtain ⟨s, rfl⟩ := second h
  exact hn (congrArg principal (show s = r from hy))

private theorem scattered (D : Set ℝ) : ScatteredSpace (X D) := by
  constructor
  intro S hs
  rw [← iteratedDerivedSet_constant_iff_preperfect.mp hs 3]
  exact eq_empty_of_subset_empty ((iteratedDerivedSet_mono (subset_univ S) 3).trans (height D).le)

end Source

section Target

private theorem basic_y (r : D) (F : ℕ) : IsOpen (basic (fun _ : K ↦ ()) r F) :=
  open_basic _ (fun _ _ ↦ isOpen_discrete _) _ _

/-- A point-finite refinement of the one-principal cover would contradict
simultaneous realization of the demands. -/
private theorem not_metacompact (hu : #D = ℵ₁) : ¬ MetacompactSpace (Y D) := by
  intro h
  let U := {u : Set (Y D) | IsOpen u ∧ (principal ⁻¹' u).Subsingleton}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (r | ⟨t, x⟩)
    · exact mem_sUnion.mpr ⟨_, ⟨basic_y r 0, fun a ha b hb ↦
        (show a = r from ha).trans (show b = r from hb).symm⟩, rfl⟩
    refine mem_sUnion.mpr ⟨_, ⟨(row_open _ t).isOpen_range, ?_⟩, mem_range_self x⟩
    rintro _ ⟨_, e⟩
    exact nomatch e
  obtain ⟨V, ho, he, hf, href⟩ := h.pointFinite_refinement U (fun _ h ↦ h.1) hc
  have pick (r : D) : ∃ v : V, principal r ∈ v.val := by
    obtain ⟨v, hv, hr⟩ := mem_sUnion.mp (he.ge (mem_univ (principal r)))
    exact ⟨⟨v, hv⟩, hr⟩
  choose v hv using pick
  have hi : Function.Injective v := by
    intro a b e
    obtain ⟨u, hu, hs⟩ := href _ (v b).property
    exact hu.2 (hs (e ▸ hv a)) (hs (hv b))
  choose G hg using fun r ↦ ((open_iff _).mp (ho _ (v r).property)).2 _ (hv r)
  obtain ⟨t, ht⟩ := simultaneous hu G
  apply ht
  apply ((hf (row t ())).preimage hi.injOn).subset
  rintro r ⟨i, h⟩
  exact hg r t (show () ∈ part (fun _ ↦ ()) t r (G r) from Or.inr ⟨i, h, rfl⟩)

end Target

/-- Collapse each clopen convergent sequence to one isolated point. -/
private def collapse : X D → Y D
  | .principal r => .principal r
  | .row t _ => .row t ()

private theorem continuous_collapse (D : Set ℝ) : Continuous (collapse (D := D)) := by
  apply continuous_def.mpr
  intro U hu
  apply (open_iff _).mpr
  refine ⟨fun t ↦ ?_, fun r hr ↦ ?_⟩
  · change IsOpen ((fun _ : K ↦ row (p := fun _ : K ↦ ()) t ()) ⁻¹' U)
    exact hu.preimage continuous_const
  obtain ⟨F, hf⟩ := ((open_iff _).mp hu).2 r hr
  refine ⟨F, fun t x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := part_hit _ hx
  exact hf t (show () ∈ part (fun _ ↦ ()) t r F from Or.inr ⟨i, hi, rfl⟩)

private theorem open_collapse (D : Set ℝ) : IsOpenMap (collapse (D := D)) := by
  intro U hu
  apply (open_iff _).mpr
  refine ⟨fun _ ↦ isOpen_discrete _, fun r hr ↦ ?_⟩
  have hr' : principal r ∈ U := by
    obtain ⟨x, hx, e⟩ := hr
    cases x with
    | principal s =>
      obtain rfl := principal.inj e
      exact hx
    | row t x => exact nomatch e
  obtain ⟨F, hf⟩ := ((open_iff _).mp hu).2 r hr'
  refine ⟨F, fun t x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := part_hit _ hx
  exact ⟨row t i, hf t (show i ∈ part id t r F from Or.inr ⟨i, hi, rfl⟩), rfl⟩

private theorem compact_collapse (y : Y D) : IsCompact (collapse ⁻¹' {y}) := by
  cases y with
  | principal r =>
    have he : collapse ⁻¹' {principal r} = {principal r} := by
      ext x
      cases x <;> simp [collapse]
    rw [he]
    exact isCompact_singleton
  | row t x =>
    have he : collapse ⁻¹' {row t x} = range (row (p := id) t : K → (X D)) := by
      ext z
      cases z <;> simp [collapse, eq_comm]
    rw [he]
    exact isCompact_range (row_continuous _ _)

private theorem open_bicompact (hQ : QSet D) : IsOpenBicompactMap (collapse (D := D)) := by
  have : NormalSpace (X D) := Separation.normal _ hQ
  refine ⟨continuous_collapse _, open_collapse _, ?_, fun y ↦ ⟨compact_collapse y, inferInstance⟩⟩
  rintro (r | ⟨t, x⟩)
  · exact ⟨principal r, rfl⟩
  exact ⟨row t ∞, rfl⟩

section Patches

private abbrev Patch (r : D) := ↥(basic (id : K → K) r 0)

private abbrev Z (D : Set ℝ) := Σ r : D, Patch r

/-- The copies of one set in all tables of a fixed height form a
locally finite family. -/
private theorem row_lf (D : Set ℝ) (n : ℕ) (U : Set K) :
    LocallyFinite (fun t : {t : Table D // t.bound = n} ↦ (row t.val '' U : Set (X D))) := by
  rintro (r | ⟨s, i⟩)
  · refine ⟨basic id r (n + 1), (open_basic id IsOpenMap.id _ _).mem_nhds rfl,
      (finite_empty).subset ?_⟩
    rintro t ⟨_, ⟨i, _, rfl⟩, hi⟩
    obtain ⟨j, hj⟩ := part_hit id (show i ∈ part id t.val r (n + 1) from hi)
    exact (Nat.not_succ_le_self _ (hj.2.trans t.property.le)).elim
  refine ⟨range (row s), (row_open id s).isOpen_range.mem_nhds (mem_range_self i),
    ((finite_singleton s).preimage Subtype.val_injective.injOn).subset ?_⟩
  rintro t ⟨_, ⟨i, _, rfl⟩, j, e⟩
  exact (row.inj e).1.symm

private theorem patch_basis (r : D) : SigmaLocallyFiniteBase (Patch r) := by
  have : SecondCountableTopology K :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  obtain ⟨u, hu⟩ := exists_seq_basis K
  let v : Patch r → X D := Subtype.val
  let L : ℕ ⊕ ℕ × ℕ → Set (Set (X D)) := Sum.elim
    (fun n ↦ {basic id r n}) (fun nk ↦
      range (fun t : {t : Table D // t.bound = nk.1} ↦ row t.val '' u nk.2))
  have hlf (i) : LocallyFinite (fun b : L i ↦ (b : Set (X D))) := by
    rcases i with n | ⟨n, k⟩
    · exact locallyFinite_of_finite (fun b : ↥({basic id r n} : Set (Set (X D))) ↦ b.val)
    exact (row_lf D n (u k)).on_range
  have ho (i) : ∀ V ∈ L i, IsOpen V := by
    rcases i with n | ⟨n, k⟩
    · rintro _ (rfl : _ = basic id r n)
      exact open_basic id IsOpenMap.id _ _
    rintro _ ⟨t, rfl⟩
    exact row_open id _ _ (hu.isOpen (mem_range_self k))
  obtain ⟨a, ha⟩ := exists_surjective_nat (ℕ ⊕ ℕ × ℕ)
  let W (n : ℕ) (b : L (a n)) := v ⁻¹' b.val
  refine ⟨⟨fun n ↦ range (W n), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_,
    fun n ↦ ((hlf (a n)).preimage_continuous
      (show Continuous v from continuous_subtypeVal)).on_range⟩⟩
  · intro V hV
    obtain ⟨n, b, rfl⟩ := mem_iUnion.mp hV
    exact (ho _ b.val b.property).preimage continuous_subtypeVal
  intro x U hx hU
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  have cover : ∃ i, ∃ b ∈ L i, v x ∈ b ∧ b ⊆ V := by
    rcases x with ⟨(s | ⟨t, i⟩), hs⟩
    · obtain rfl : s = r := hs
      obtain ⟨m, hm⟩ := ((open_iff id).mp hV).2 _ hx
      refine ⟨.inl m, basic id s m, rfl, rfl, ?_⟩
      rintro (r | ⟨t, i⟩) h
      · obtain rfl : r = s := h
        exact hx
      exact hm t h
    obtain ⟨U, ⟨k, rfl⟩, hki, hsub⟩ := hu.exists_subset_of_mem_open
      (show i ∈ row t ⁻¹' V from hx) (((open_iff id).mp hV).1 t)
    exact ⟨.inr (t.bound, k), _, ⟨⟨t, rfl⟩, rfl⟩, ⟨_, hki, rfl⟩,
      image_subset_iff.mpr hsub⟩
  obtain ⟨i, b, hb, hxb, he⟩ := cover
  obtain ⟨n, rfl⟩ := ha i
  exact ⟨v ⁻¹' b, mem_iUnion.mpr ⟨n, ⟨⟨b, hb⟩, rfl⟩⟩, hxb, preimage_mono he⟩

private theorem metric (hQ : QSet D) : MetrizableSpace (Z D) := by
  have : NormalSpace (X D) := Separation.normal _ hQ
  have hm (r : D) : MetrizableSpace (Patch r) := by
    have := patch_basis r
    exact metrizableSpace_of_sigmaLocallyFiniteBase
  let (r : D) : MetricSpace (Patch r) := metrizableSpaceMetric (Patch r)
  let : MetricSpace (Z D) := Metric.Sigma.metricSpace
  exact inferInstanceAs (MetrizableSpace (Z D))

private theorem scattered_sum (D : Set ℝ) : ScatteredSpace (Z D) := by
  have := scattered D
  apply scatteredSpace_iff_exists_isolated.mpr
  rintro S ⟨⟨r, x⟩, hx⟩
  have : ScatteredSpace (Patch r) :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact ScatteredSpace.exists_isolated_of_isOpenEmbedding (IsOpenEmbedding.sigmaMk (i := r))
    ⟨_, hx, x, rfl⟩

/-- Forgetting the choice of patch is a finite-to-one open map. -/
private def project (z : Z D) : X D := z.2.val

private theorem finite_project (x : X D) : (project ⁻¹' {x}).Finite := by
  have hf : {r : D | x ∈ basic id r 0}.Finite := by
    cases x with
    | principal r =>
      exact (finite_singleton r).subset fun s hs ↦ (show r = s from hs).symm
    | row t i =>
      apply ((finite_singleton (t.label i)).insert (t.label ∞)).subset
      intro r hr
      rcases (show i ∈ part id t r 0 from hr) with h | ⟨j, h, hj⟩
      · exact Or.inl h.1.symm
      obtain rfl : j = i := hj
      exact Or.inr h.1.symm
  have hi : InjOn (Sigma.fst : Z D → D) (project ⁻¹' {x}) := by
    rintro ⟨r, y⟩ (hy : y.val = x) ⟨s, z⟩ (hz : z.val = x) (e : r = s)
    subst s
    exact congrArg (Sigma.mk r) (Subtype.ext (hy.trans hz.symm))
  apply (finite_image_iff hi).mp
  apply hf.subset
  rintro _ ⟨⟨r, y⟩, (hy : y.val = x), rfl⟩
  exact hy ▸ y.property

private theorem open_project (hQ : QSet D) : IsOpenBicompactMap (project (D := D)) := by
  have := metric hQ
  refine ⟨continuous_sigma_iff.mpr (fun _ ↦ continuous_subtypeVal),
    isOpenMap_sigma.mpr (fun r ↦ (open_basic id IsOpenMap.id r 0).isOpenMap_subtypeVal),
    ?_, fun x ↦ ⟨(finite_project x).isCompact, inferInstance⟩⟩
  rintro (r | ⟨t, i⟩)
  · exact ⟨⟨r, principal r, rfl⟩, rfl⟩
  exact ⟨⟨t.label ∞, row t i, Or.inl ⟨rfl, Nat.zero_le _⟩⟩, rfl⟩

end Patches

/-- The metric sum maps onto the sequence space, and collapsing the
sequences gives the second map. -/
private theorem mobi (hQ : QSet D) :
    InMobi @IsT4Class @IsScatteredClass @AnyFiberClass (Y D) := by
  let W : Fin 3 → Type
    | 0 => Z D
    | 1 => X D
    | 2 => Y D
  let t : ∀ j, TopologicalSpace (W j)
    | 0 => inferInstanceAs (TopologicalSpace (Z D))
    | 1 => inferInstanceAs (TopologicalSpace (X D))
    | 2 => inferInstanceAs (TopologicalSpace (Y D))
  refine ⟨1, W, t, metric hQ, scattered_sum D, ?_, ?_, ⟨Homeomorph.refl _⟩⟩
  · intro j hj
    match j with
    | 0 => exact (hj rfl).elim
    | 1 => exact ⟨Separation.normal _ hQ, inferInstanceAs (T1Space (X D))⟩
    | 2 => exact ⟨Separation.normal _ hQ, inferInstanceAs (T1Space (Y D))⟩
  intro j
  match j with
  | 0 => exact ⟨project, open_project hQ, fun _ ↦ trivial⟩
  | 1 => exact ⟨collapse, open_bicompact hQ, fun _ ↦ trivial⟩

private theorem mobi4 {W : Type} [TopologicalSpace W]
    (h : InMobi @IsT4Class @IsScatteredClass @AnyFiberClass W) :
    GeneralAndOrdered.IsMOBI4 W := by
  obtain ⟨k, V, t, hm, _, ht, hf, he⟩ := h
  refine ⟨k + 1, V, t, hm, ht, fun j ↦ ?_, he⟩
  obtain ⟨f, ⟨hc, ho, hs, hk⟩, -⟩ := hf j
  exact ⟨f, hc, ho, hs, fun y ↦ (hk y).1⟩

/-- A locally finite family meets a compact fibre in only finitely
many members. Hence the images form a point-finite family. -/
private theorem metacompact_image {V W : Type} [TopologicalSpace V] [TopologicalSpace W]
    [MetrizableSpace V] (f : V → W) (hc : Continuous f) (ho : IsOpenMap f)
    (hs : Function.Surjective f) (hk : ∀ y, IsCompact (f ⁻¹' {y})) : MetacompactSpace W := by
  let := metrizableSpaceMetric V
  constructor
  intro U hu hcU
  have he : ⋃ i : U, f ⁻¹' i.val = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, h, h'⟩ := mem_sUnion.mp (hcU.ge (mem_univ (f x)))
    exact mem_iUnion.mpr ⟨⟨u, h⟩, h'⟩
  obtain ⟨v, hv, hcov, hlf, href⟩ :=
    precise_refinement _ (fun i ↦ (hu _ i.property).preimage hc) he
  let w (i : U) := f '' v i
  refine ⟨range w, ?_, ?_, fun y ↦ ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ho _ (hv i)
  · apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.ge (mem_univ x))
    exact mem_sUnion.mpr ⟨_, mem_range_self i, x, hi, rfl⟩
  · apply (finite_image_iff Subtype.val_injective.injOn).mp
    apply ((hlf.finite_nonempty_inter_compact (hk y)).image w).subset
    rintro _ ⟨⟨_, ⟨i, rfl⟩⟩, ⟨x, hx, hxy⟩, rfl⟩
    exact ⟨i, ⟨x, hx, hxy⟩, rfl⟩
  rintro _ ⟨i, rfl⟩
  exact ⟨i.val, i.property, image_subset_iff.mpr (href i)⟩

private theorem first {W : Type} [TopologicalSpace W]
    (h : InMobiGen @IsT4Class @IsScatteredClass @AnyFiberClass 1 W) :
    MetacompactSpace W := by
  obtain ⟨V, t, hm, _, _, hf, ⟨e⟩⟩ := h
  obtain ⟨f, ⟨hc, ho, hs, hk⟩, -⟩ := hf 0
  refine @metacompact_image (V 0) W _ _ hm (e ∘ f) (e.continuous.comp hc)
    (e.isOpenMap.comp ho) (e.surjective.comp hs) ?_
  intro y
  obtain ⟨z, rfl⟩ := e.surjective y
  rw [preimage_comp, show e ⁻¹' {e z} = {z} by ext x; exact e.injective.eq_iff]
  exact (hk _).1

open SetTheory SuslinLine

private theorem witness (hMA : MartinsAxiomSigmaCentredFull)
    (hCH : ¬ (continuum.{0} = aleph 1)) :
    ∃ (W : Type) (_ : TopologicalSpace W),
      InMobi @IsT4Class @IsScatteredClass @AnyFiberClass W ∧ ¬ MetacompactSpace W := by
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp
    (mk_real ▸ aleph_one_le_continuum : ℵ₁ ≤ #ℝ)
  have hQ : QSet A := by
    intro S
    obtain ⟨F, hc, hf⟩ := GruenhageNyikos.exists_fSigma_of_maSigmaCentred_not_ch hMA hCH hA.le
      (show Subtype.val '' S ⊆ A from image_subset_iff.mpr fun a _ ↦ a.property)
    refine ⟨fun n ↦ Subtype.val ⁻¹' F n, fun n ↦ (hc n).preimage continuous_subtypeVal, ?_⟩
    ext x
    rw [← Subtype.val_injective.mem_set_image, hf]
    simp only [mem_iUnion, mem_inter_iff, x.property, and_true, mem_preimage]
  exact ⟨Y A, inferInstance, mobi hQ, not_metacompact hA⟩

/-- TBE-OP-2663, negative side in Model 7a. -/
public theorem op2663 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) :
    ¬ GeneralAndOrdered.Mobi4Metacompact := by
  obtain ⟨W, t, hw, hn⟩ := witness h.2.1 h.2.2.1
  exact fun hp ↦ hn (hp W (mobi4 hw))

/-- TBE-OP-3059, negative side in Model 7a. -/
public theorem op3059 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) : ¬ Mobi4ScatteredMetacompact := by
  obtain ⟨W, t, hw, hn⟩ := witness h.2.1 h.2.2.1
  exact fun hp ↦ hn (hp W hw)

/-- TBE-OP-4315, negative side in Model 7a. -/
public theorem op4315 (h : ExistsBinarySouslinTree ∧ MartinsAxiomSigmaCentredFull ∧
    ¬ (continuum.{0} = aleph 1) ∧ continuum.{0} = aleph 2) : ¬ Mobi4ScatteredEqualsFirstGen := by
  obtain ⟨W, t, hw, hn⟩ := witness h.2.1 h.2.2.1
  exact fun hp ↦ hn (first (hp W hw))

end TopologyByExample.OpenProblems.Resolved.MobiQ
