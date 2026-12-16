/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableLevelsTails

/-!
# Biconnectedness via finite changes of rows

Every nondegenerate connected set is unbounded. At all sufficiently high levels it meets
the boundary. In one block choose a boundary point at each positive level. Above all the
finitely many changes per chosen row, these points realize every finite pattern. Thus on
the first level of every sufficiently high block, the connected set must meet the boundary
in a set of rows realizing every pattern. Two such sets intersect by maximal independence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.SeparableLevels

variable {S : Set Point}

/-- A point has a defined bit incompatible with a given assignment. -/
private def against (F : Set Coord) (p : Coord → Bool) : Set Point :=
  {x | ∃ i ∈ F, ¬edge i.1 x ∧ bit x i ≠ p i}

private theorem open_against (F : Set Coord) (p : Coord → Bool) : IsOpen (against F p) := by
  rintro x ⟨i, hi, he, hb⟩
  refine ⟨{i}, finite_singleton i, bit x, ?_, fun y hy ↦ ?_⟩
  · rintro _ (rfl : _ = i)
    exact ⟨he, rfl⟩
  exact ⟨i, hi, (hy i rfl).1, fun h ↦ hb ((hy i rfl).2.symm.trans h)⟩

private theorem crossing (hS : IsPreconnected S) {F : Set Coord} (hF : F.Finite)
    {p : Coord → Bool} (hx : (S ∩ box F p).Nonempty) (hy : (S ∩ against F p).Nonempty) :
    ∃ z ∈ S, z ∉ box F p ∧ z ∉ against F p := by
  by_contra h
  have hc : S ⊆ box F p ∪ against F p := by
    intro z hz
    by_contra hh
    exact h ⟨z, hz, fun h ↦ hh (.inl h), fun h ↦ hh (.inr h)⟩
  obtain ⟨z, -, hz, i, hi, -, he⟩ := hS _ _ (open_box hF p) (open_against F p) hc hx hy
  exact he (hz i hi).2

private theorem equal_bit (hS : IsPreconnected S) {x y : Point} (hx : x ∈ S) (hy : y ∈ S)
    {i : Coord} (he : ∀ z ∈ S, ¬edge i.1 z) : bit x i = bit y i := by
  by_contra hn
  obtain ⟨z, hz, hnz, ha⟩ := crossing hS (finite_singleton i)
    (p := bit x) ⟨x, hx, fun j hj ↦ by
      rw [mem_singleton_iff.mp hj]
      exact ⟨he x hx, rfl⟩⟩ ⟨y, hy, i, rfl, he y hy, Ne.symm hn⟩
  apply hnz
  intro j hj
  rw [mem_singleton_iff.mp hj]
  exact ⟨he z hz, of_not_not fun h ↦ ha ⟨i, rfl, he z hz, h⟩⟩

/-- Countably many coordinates all lie below one block. -/
theorem bound_coords {E : Set Coord} (hE : E.Countable) :
    ∃ a : OmegaOne, ∀ i ∈ E, i.1 < stage a 0 := by
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    (hE.image fun i ↦ (ofLex i.1).1)
  obtain ⟨b, hb⟩ := exists_gt a
  exact ⟨b, fun _ hi ↦ Prod.Lex.left _ _ ((ha (mem_image_of_mem _ hi)).trans_lt hb)⟩

private theorem same_key (hS : IsPreconnected S) {l : Level} (hl : ∀ x ∈ S, level x ≤ l)
    {x y : Point} (hx : x ∈ S) (hy : y ∈ S) : x.key = y.key := by
  by_contra hxy
  obtain ⟨a, ha⟩ := bound_coords (x.finite.union y.finite).countable
  obtain ⟨b, hb⟩ := exists_gt (max l (stage a 0))
  let i : Coord := (b, Sum.inl (x.key, y.key))
  have h (z) (hz : z ∈ S) : level z < i.1 :=
    (hl z hz).trans_lt ((le_max_left _ _).trans_lt hb)
  have hne : i ∉ x.edits ∪ y.edits :=
    fun hi ↦ (ha i hi).not_ge ((le_max_right _ _).trans hb.le)
  have hh := equal_bit hS hx hy (i := i) (fun z hz ↦ not_edge_above (h z hz))
  rw [bit_above (h x hx) (fun hi ↦ hne (.inl hi)), bit_above (h y hy) (fun hi ↦ hne (.inr hi)),
    table.pos _ _ _ (active_above (h x hx)), table.neg _ _ _ (Ne.symm hxy)
      (active_above (h y hy))] at hh
  contradiction

private theorem unbounded (hS : IsPreconnected S) (hn : S.Nontrivial) (l : Level) :
    ∃ x ∈ S, l < level x := by
  classical
  by_contra! hl
  obtain ⟨x, hx, y, hy, hxy⟩ := hn
  have hk := same_key hS hl hx hy
  have he (i : Coord) (hi : level x < i.1) : bit x i = bit y i := by
    apply equal_bit hS hx hy
    intro z hz
    apply not_edge_above (i := i)
    unfold level
    rw [same_key hS hl hz hx]
    exact hi
  apply hxy
  apply Point.ext hk
  ext i
  by_cases hi : level x < i.1
  · have hh := he i hi
    have hj : level y < i.1 := by unfold level; rw [← hk]; exact hi
    simp only [bit, hi.not_gt, hj.not_gt, ite_false, hk] at hh
    by_cases h : i ∈ x.edits <;> by_cases h' : i ∈ y.edits <;> simp_all only
      [ite_true, ite_false, Bool.not_eq_self, Bool.eq_not_self, iff_self]
  have hi' : ¬ level y < i.1 := by unfold level; rw [← hk]; exact hi
  exact iff_of_false (fun h ↦ hi (x.valid i h).2) fun h ↦ hi' (y.valid i h).2

/-- A connected subset crossing a bit equal to one must hit the boundary of its level,
preserving any finitely many prescribed higher bits. -/
private theorem hit_edge (hS : IsPreconnected S) (hn : S.Nontrivial) {i : Coord}
    {F : Set Coord} (hF : F.Finite) (hu : ∀ j ∈ F, i.1 < j.1)
    {p : Coord → Bool} (hp : p i = true) {x : Point} (hx : x ∈ S)
    (hb : x ∈ box (insert i F) p) :
    ∃ z ∈ S, edge i.1 z ∧ z ∈ box F p := by
  obtain ⟨y, hy, hiy⟩ := unbounded hS hn i.1
  obtain ⟨z, hz, hzb, hza⟩ := crossing hS (hF.insert i) ⟨x, hx, hb⟩
    ⟨y, hy, i, mem_insert _ _, fun he ↦ hiy.ne he.1.symm,
      by rw [bit_below hiy, hp]; decide⟩
  have hle : level z ≤ i.1 := by
    by_contra! h
    exact hza ⟨i, mem_insert _ _, fun he ↦ h.ne he.1.symm,
      by rw [bit_below h, hp]; decide⟩
  have hbz : z ∈ box F p := by
    intro j hj
    have he : ¬edge j.1 z := not_edge_above (i := j) (hle.trans_lt (hu j hj))
    exact ⟨he, of_not_not fun h ↦ hza ⟨j, .inr hj, he, h⟩⟩
  refine ⟨z, hz, ?_, hbz⟩
  by_contra he
  apply hzb
  intro j hj
  rcases mem_insert_iff.mp hj with rfl | h
  · exact ⟨he, of_not_not fun h ↦ hza ⟨_, mem_insert _ _, he, h⟩⟩
  exact hbz j h

private theorem high_edges (hS : IsPreconnected S) (hn : S.Nontrivial) :
    ∃ a : OmegaOne, ∀ n : ℕ, ∃ z ∈ S, edge (stage a (n + 1)) z := by
  obtain ⟨x, hx⟩ := hn.nonempty
  obtain ⟨b, hb⟩ := bound_coords x.finite.countable
  obtain ⟨a, ha⟩ := exists_gt (max b (ofLex (level x)).1)
  refine ⟨a, fun n ↦ ?_⟩
  let l := stage a (n + 1)
  let i : Coord := (l, Sum.inl (x.key, x.key))
  have hi : level x < i.1 := Prod.Lex.left _ _ ((le_max_right _ _).trans_lt ha)
  have he : i ∉ x.edits := fun h ↦
    (hb i h).not_ge (show stage b 0 < l from
      Prod.Lex.left _ _ ((le_max_left _ _).trans_lt ha)).le
  have hbit : bit x i = true :=
    (bit_above hi he).trans (table.pos _ _ _ (active_above hi))
  have hbox : x ∈ box (insert i ∅) (bit x) := by
    intro j hj
    have hj' : j = i := by simpa using hj
    subst j
    exact ⟨not_edge_above hi, rfl⟩
  obtain ⟨z, hz, hze, -⟩ := hit_edge hS hn (i := i) finite_empty
    (fun _ h ↦ h.elim) hbit hx hbox
  exact ⟨z, hz, hze⟩

private theorem key_sample {a : OmegaOne} {n : ℕ} {z : Point}
    (h : edge (stage a (n + 1)) z) : z.key = (samples a, n) := by
  obtain ⟨hl, he⟩ := h
  unfold level at hl
  rcases hk : z.key with ⟨l | b | b, m⟩ <;> rw [hk] at hl he
  · exact he.elim
  · simp [rank, stage] at hl
  simpa [rank, stage, samples] using hl

private theorem plain_initial {a : OmegaOne} {z : Point} (h : edge (stage a 0) z) :
    ∃ n, z = plain (initial a, n) := by
  obtain ⟨hl, he⟩ := h
  unfold level at hl
  rcases hk : z.key with ⟨l | b | b, m⟩ <;> rw [hk] at hl he
  · exact he.elim
  · have : b = a := by simpa [rank, stage] using hl
    subst b
    refine ⟨m, Point.ext hk (eq_empty_iff_forall_notMem.mpr ?_)⟩
    intro i hi
    have hh := (z.valid _ hi).1
    rw [hk] at hh
    exact hh
  simp [rank, stage] at hl

/-- Once the changes to the selected sample rows have been left behind, every higher
finite pattern is realized in the connected subset. -/
private theorem final_patterns (hS : IsPreconnected S) (hn : S.Nontrivial) :
    ∃ b : OmegaOne, ∀ F : Set Coord, F.Finite → (∀ i ∈ F, stage b 0 ≤ i.1) →
      ∀ p : Coord → Bool, (S ∩ box F p).Nonempty := by
  obtain ⟨a, ha⟩ := high_edges hS hn
  choose z hz he using ha
  obtain ⟨c, hc⟩ := bound_coords (countable_iUnion fun n ↦ (z n).finite.countable)
  obtain ⟨b, hb⟩ := exists_gt (max a c)
  refine ⟨b, fun F hf hl p ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := table.fills (samples a) F hf (subset_univ _) p
  refine ⟨z n, hz n, fun i hi ↦ ?_⟩
  have hlt : level (z n) < i.1 := by
    rw [(he n).1]
    exact (show stage a (n + 1) < stage b 0 from
      Prod.Lex.left _ _ ((le_max_left _ _).trans_lt hb)).trans_le (hl i hi)
  have hne : i ∉ (z n).edits := fun h ↦
    (hc i (mem_iUnion.mpr ⟨n, h⟩)).not_ge ((show stage c 0 < stage b 0 from
      Prod.Lex.left _ _ ((le_max_right _ _).trans_lt hb)).le.trans (hl i hi))
  refine ⟨not_edge_above hlt, ?_⟩
  rw [bit_above hlt hne, key_sample (he n)]
  exact hn i hi

private theorem final_dense (hS : IsPreconnected S) (hn : S.Nontrivial) :
    ∃ b : OmegaOne, ∀ a ≥ b, Fills (table.row (initial a)) (active (initial a))
      {n | plain (initial a, n) ∈ S} := by
  classical
  obtain ⟨b, hb⟩ := final_patterns hS hn
  refine ⟨b, fun a ha F hf hl p ↦ ?_⟩
  let i : Coord := (stage a 0, Sum.inr ∅)
  let q := fun j ↦ if j = i then true else p j
  have hba : stage b 0 ≤ i.1 := by
    rcases ha.eq_or_lt with h | h
    · subst b
      exact le_refl (stage a 0)
    exact (show stage b 0 < stage a 0 from Prod.Lex.left _ _ h).le
  have hgt : ∀ j ∈ F, i.1 < j.1 := fun _ h ↦ hl h
  obtain ⟨x, hx, hbox⟩ := hb _ (hf.insert i) (by
    intro j hj
    rcases mem_insert_iff.mp hj with rfl | h
    · exact hba
    exact hba.trans (hgt j h).le) q
  obtain ⟨z, hz, he, hzF⟩ := hit_edge hS hn hf hgt (by simp [q]) hx hbox
  obtain ⟨n, rfl⟩ := plain_initial he
  refine ⟨n, hz, fun j hj ↦ ?_⟩
  have h := (hzF j hj).2
  have hl' : level (plain (initial a, n)) < j.1 := hgt j hj
  have hne : j ≠ i := fun h ↦ (hgt j hj).ne (congrArg Prod.fst h.symm)
  rw [bit_above hl' (by simp [plain]), show q j = p j from ite_eq_right hne] at h
  exact h

/-- Two nondegenerate connected subsets share an initial boundary point. -/
theorem meet_of_preconnected {T : Set Point} (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hs : S.Nontrivial) (ht : T.Nontrivial) : (S ∩ T).Nonempty := by
  obtain ⟨a, ha⟩ := final_dense hS hs
  obtain ⟨b, hb⟩ := final_dense hT ht
  obtain ⟨n, hn⟩ := table.meet _ _ _ (ha _ (le_max_left a b)) (hb _ (le_max_right a b))
  exact ⟨plain (initial (max a b), n), hn⟩

/-- The space of partial binary rows is biconnected. -/
theorem biconnected : BiconnectedSpace Point where
  isPreconnected_univ := by
    have hu : tail ⊥ = univ := eq_univ_of_forall fun x ↦ bot_le (a := level x)
    rw [← hu]
    exact tail_preconnected _
  partition_subsingleton S T hs ht hd _ := by
    by_contra! hn
    obtain ⟨_, hx, hy⟩ := meet_of_preconnected hs ht hn.1 hn.2
    exact disjoint_left.mp hd hx hy

end TopologyByExample.SeparableLevels
