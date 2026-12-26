/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Path
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic

/-!
# Arcs with ties

All spaces here are sets of sequences of triples of real numbers. The third number is a time, and
the arc over a function `φ` consists of the sequences whose times are all `φ q`, with `q` recorded
in the first term. One stage of the construction attaches to the arc finitely many ties, one for
each pair of a small interval of times and a strand of the arc over it, and each tie is a path
which runs through everything that the preceding stage has near this time.

The main result `exists_step` describes one stage. Its last part says that, over an interval of
times and away from the points over one point of the preceding stage, the new stage retracts to the
arc with a small change of time.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.TieStage

/-! ### Sets which are paths between any two of their points -/

section Good

variable {X : Type*} [TopologicalSpace X]

/-- Any two points of the set are the ends of a path whose range is the whole set. -/
@[expose] public def Good (A : Set X) : Prop :=
  A.Nonempty ∧ ∀ p ∈ A, ∀ q ∈ A, ∃ γ : Path p q, range γ = A

public theorem Good.isPathConnected {A : Set X} (h : Good A) : IsPathConnected A := by
  obtain ⟨p, hp⟩ := h.1
  refine ⟨p, hp, fun {q} hq ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := h.2 p hp q hq
  exact ⟨γ, fun t ↦ hγ ▸ mem_range_self t⟩

public theorem Good.isCompact {A : Set X} (h : Good A) : IsCompact A := by
  obtain ⟨p, hp⟩ := h.1
  obtain ⟨γ, hγ⟩ := h.2 p hp p hp
  rw [← hγ]; exact isCompact_range γ.continuous

/-- The range of a path is good. -/
public theorem good_range {f : unitInterval → X} (hf : Continuous f) : Good (range f) := by
  refine ⟨range_nonempty f, ?_⟩
  rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.1
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  let α : Path s 0 := PathConnectedSpace.somePath s 0
  let β : Path (0 : unitInterval) 1 := ⟨⟨id, continuous_id⟩, rfl, rfl⟩
  let δ : Path 1 t := PathConnectedSpace.somePath 1 t
  refine ⟨((α.trans β).trans δ).map hf, ?_⟩
  have h : range ((α.trans β).trans δ) = univ := by
    refine eq_univ_of_forall fun r ↦ ?_
    rw [Path.trans_range, Path.trans_range]
    exact Or.inl (Or.inr ⟨r, rfl⟩)
  rw [Path.map_coe, range_comp, h, image_univ]

/-- The union of two good sets with a common point is good. -/
public theorem Good.union {A B : Set X} (hA : Good A) (hB : Good B) {c : X} (hcA : c ∈ A)
    (hcB : c ∈ B) : Good (A ∪ B) := by
  refine ⟨⟨c, Or.inl hcA⟩, fun p hp q hq ↦ ?_⟩
  have h1 {p : X} (hp : p ∈ A ∪ B) : ∃ γ : Path p c, range γ ⊆ A ∪ B ∧ p ∈ range γ := by
    rcases hp with h | h
    · obtain ⟨γ, hγ⟩ := hA.2 p h c hcA
      exact ⟨γ, hγ ▸ subset_union_left, hγ ▸ h⟩
    · obtain ⟨γ, hγ⟩ := hB.2 p h c hcB
      exact ⟨γ, hγ ▸ subset_union_right, hγ ▸ h⟩
  obtain ⟨α, hα, -⟩ := h1 hp
  obtain ⟨β, hβ, -⟩ := h1 hq
  obtain ⟨γ, hγ⟩ := hA.2 c hcA c hcA
  obtain ⟨δ, hδ⟩ := hB.2 c hcB c hcB
  refine ⟨(α.trans (γ.trans δ)).trans β.symm, ?_⟩
  rw [Path.trans_range, Path.trans_range, Path.trans_range, Path.symm_range, hγ, hδ]
  exact subset_antisymm (union_subset (union_subset hα Subset.rfl) hβ)
    (subset_union_right.trans subset_union_left)

/-- A finite union of good sets with a common point is good. -/
public theorem good_iUnion {A : ℕ → Set X} {c : X} {L : ℕ} (hL : 0 < L)
    (hA : ∀ l < L, Good (A l) ∧ c ∈ A l) : Good (⋃ l < L, A l) := by
  induction L with
  | zero => exact absurd hL (lt_irrefl _)
  | succ L ih =>
    have hu : ⋃ l < L + 1, A l = (⋃ l < L, A l) ∪ A L := by
      ext x
      simp only [mem_iUnion, mem_union, exists_prop, Nat.lt_succ_iff_lt_or_eq]
      constructor
      · rintro ⟨l, h | rfl, hx⟩
        · exact Or.inl ⟨l, h, hx⟩
        · exact Or.inr hx
      · rintro (⟨l, h, hx⟩ | hx)
        · exact ⟨l, Or.inl h, hx⟩
        · exact ⟨L, Or.inr rfl, hx⟩
    rw [hu]
    rcases L.eq_zero_or_pos with rfl | h
    · simpa using (hA 0 one_pos).1
    · refine (ih h fun l hl ↦ hA l (hl.trans L.lt_succ_self)).union (hA L L.lt_succ_self).1
        (mem_iUnion₂.2 ⟨0, h, (hA 0 (Nat.succ_pos _)).2⟩) (hA L L.lt_succ_self).2

end Good

/-! ### The ambient space -/

/-- Sequences of triples of real numbers. -/
public abbrev Seq : Type := ℕ → ℝ × ℝ × ℝ

/-- The terms up to `n`, followed by zeros. -/
@[expose] public def tr (n : ℕ) (x : Seq) : Seq := fun j ↦ if j ≤ n then x j else 0

/-- The time of the term of index `n`. -/
@[expose] public def time (n : ℕ) (x : Seq) : ℝ := (x n).2.2

/-- The arc over `φ`. -/
@[expose] public def arc (φ : ℝ → ℝ) (q : ℝ) : Seq := fun j ↦ (if j = 0 then q else 0, 0, φ q)

public theorem continuous_tr (n : ℕ) : Continuous (tr n) := by
  refine continuous_pi fun j ↦ ?_
  unfold tr
  split_ifs
  · exact continuous_apply j
  · exact continuous_const

public theorem continuous_time (n : ℕ) : Continuous (time n) :=
  (continuous_snd.comp continuous_snd).comp (continuous_apply n)

public theorem continuous_arc {φ : ℝ → ℝ} (hφ : Continuous φ) : Continuous (arc φ) := by
  refine continuous_pi fun j ↦ ?_
  unfold arc
  split_ifs
  · exact continuous_id.prodMk (continuous_const.prodMk hφ)
  · exact continuous_const.prodMk (continuous_const.prodMk hφ)

public theorem tr_tr {m n : ℕ} (h : m ≤ n) (x : Seq) : tr m (tr n x) = tr m x := by
  funext j
  unfold tr
  split_ifs with h1 h2
  · rfl
  · exact absurd (h1.trans h) h2
  · rfl

public theorem time_tr {m n : ℕ} (h : m ≤ n) (x : Seq) : time m (tr n x) = time m x := by
  unfold time tr; rw [ite_eq_left h]

/-- The set of points of a stage. -/
@[expose] public def carrier (N : ℕ) (G : ℕ → Set Seq) : Set Seq := ⋃ i < N, G i

/-- One stage: `N` good sets, one for each interval of times of length `1 / N`. -/
public structure Stage (φ : ℝ → ℝ) (n N : ℕ) (G : ℕ → Set Seq) : Prop where
  pos : 0 < N
  good : ∀ i < N, Good (G i)
  time_near : ∀ i < N, ∀ x ∈ G i, |time n x - i / N| ≤ 3 / N
  arc_mem : ∀ q ∈ Icc (0 : ℝ) 1, ∀ i < N, φ q ∈ Icc ((i : ℝ) / N) ((i + 1) / N) →
    tr n (arc φ q) ∈ G i
  supp : ∀ i < N, ∀ x ∈ G i, tr n x = x

/-- The relation between consecutive stages. -/
public structure Step (φ : ℝ → ℝ) (n N : ℕ) (G : ℕ → Set Seq) (N' : ℕ) (G' : ℕ → Set Seq) :
    Prop where
  map : ∀ x ∈ carrier N' G', tr n x ∈ carrier N G
  time_near : ∀ x ∈ carrier N' G', |time (n + 1) x - time n x| ≤ 4 / N
  retract : ∀ i < N, ∀ p ∈ G i, ∃ ρ : Seq → ℝ,
    ContinuousOn ρ {x | x ∈ carrier N' G' ∧ tr n x ≠ p ∧
      time (n + 1) x ∈ Ioo ((i : ℝ) / N) ((i + 1) / N)} ∧
    ∀ x ∈ carrier N' G', tr n x ≠ p → time (n + 1) x ∈ Ioo ((i : ℝ) / N) ((i + 1) / N) →
      ρ x ∈ Icc (0 : ℝ) 1 ∧ |φ (ρ x) - time (n + 1) x| ≤ 1 / N'

/-- The first stage is the arc. -/
public theorem stage_zero {φ : ℝ → ℝ} (hφ : Continuous φ) (h01 : ∀ q ∈ Icc (0 : ℝ) 1,
    φ q ∈ Icc (0 : ℝ) 1) :
    Stage φ 0 1 fun _ ↦ range fun s : unitInterval ↦ tr 0 (arc φ s) where
  pos := one_pos
  good _ _ := good_range ((continuous_tr 0).comp ((continuous_arc hφ).comp continuous_subtypeVal))
  time_near i hi := by
    rintro _ ⟨s, rfl⟩
    have := h01 s s.property
    obtain rfl : i = 0 := by omega
    rw [time_tr le_rfl, abs_le]
    change _ ≤ φ s - _ ∧ φ s - _ ≤ _
    norm_num; constructor <;> linarith [this.1, this.2]
  arc_mem q hq _ _ _ := ⟨⟨q, hq⟩, rfl⟩
  supp := by
    rintro _ _ _ ⟨s, rfl⟩
    exact tr_tr le_rfl _

/-! ### Ties -/

/-- The point of the tie with number `c` over the point `y`, at the parameter `s`. -/
private noncomputable def tie (φ : ℝ → ℝ) (n c : ℕ) (u v : ℝ) (y : Seq) (s : unitInterval) : Seq :=
  Function.update y (n + 1) ((c + 1 : ℝ) * (s * (1 - s)), (c + 1 : ℝ) * (s * (s * (1 - s))),
    (1 - s) * φ u + s * φ v)

private theorem continuous_tie {φ : ℝ → ℝ} {n c : ℕ} {u v : ℝ} {γ : unitInterval → Seq}
    (hγ : Continuous γ) : Continuous fun s ↦ tie φ n c u v (γ s) s :=
  hγ.update (n + 1) (by fun_prop)

private theorem tie_time {φ : ℝ → ℝ} {n c : ℕ} {u v : ℝ} {y : Seq} {s : unitInterval} :
    time (n + 1) (tie φ n c u v y s) = (1 - s) * φ u + s * φ v := by
  unfold time tie; rw [Function.update_self]

private theorem tr_tie {φ : ℝ → ℝ} {n c : ℕ} {u v : ℝ} {y : Seq} {s : unitInterval}
    (hy : tr n y = y) : tr n (tie φ n c u v y s) = y := by
  rw [← hy]
  funext j
  unfold tr tie
  split_ifs with h
  · rw [Function.update_of_ne (by omega), ite_eq_left h]
  · rfl

private theorem tr_succ_tie {φ : ℝ → ℝ} {n c : ℕ} {u v : ℝ} {y : Seq} {s : unitInterval}
    (hy : tr n y = y) : tr (n + 1) (tie φ n c u v y s) = tie φ n c u v y s := by
  funext j
  unfold tr
  split_ifs with h
  · rfl
  · unfold tie
    rw [Function.update_of_ne (by omega), ← hy]
    unfold tr
    rw [ite_eq_right (by omega)]

private theorem tie_end {φ : ℝ → ℝ} {n c : ℕ} {u v q : ℝ} {s : unitInterval}
    (hs : (s : ℝ) * (1 - s) = 0) (ht : (1 - s) * φ u + s * φ v = φ q) :
    tie φ n c u v (tr n (arc φ q)) s = tr (n + 1) (arc φ q) := by
  funext j
  unfold tie
  by_cases hj : j = n + 1
  · subst hj
    rw [Function.update_self, hs, ht]
    unfold tr arc
    simp
  · rw [Function.update_of_ne hj]
    unfold tr
    split_ifs with h1 h2 h2
    · rfl
    · omega
    · omega
    · rfl

private theorem arc_injective {φ : ℝ → ℝ} {n : ℕ} {q r : ℝ}
    (h : tr n (arc φ q) = tr n (arc φ r)) : q = r := by
  have := congrArg (fun x : Seq ↦ (x 0).1) h
  simpa [tr, arc] using this

private theorem tie_eq_arc {φ : ℝ → ℝ} {n c : ℕ} {u v q : ℝ} {y : Seq} {s : unitInterval}
    (h : tie φ n c u v y s = tr (n + 1) (arc φ q)) : (s : ℝ) * (1 - s) = 0 := by
  have := congrArg (fun x : Seq ↦ (x (n + 1)).1) h
  simp only [tie, Function.update_self, tr, arc, le_refl, ite_true, Nat.succ_ne_zero,
    ite_false] at this
  exact (mul_eq_zero.1 this).resolve_left (by positivity)

private theorem tie_eq_tie {φ : ℝ → ℝ} {n c c' : ℕ} {u v u' v' : ℝ} {y y' : Seq}
    {s s' : unitInterval} (h : tie φ n c u v y s = tie φ n c' u' v' y' s')
    (hs : (s : ℝ) * (1 - s) ≠ 0) : c = c' ∧ s = s' := by
  have h1 := congrArg (fun x : Seq ↦ (x (n + 1)).1) h
  have h2 := congrArg (fun x : Seq ↦ (x (n + 1)).2.1) h
  simp only [tie, Function.update_self] at h1 h2
  have hc : (0 : ℝ) < c + 1 := by positivity
  have hne : (c + 1 : ℝ) * (s * (1 - s)) ≠ 0 := mul_ne_zero hc.ne' hs
  have hss : (s : ℝ) = s' := by
    refine mul_left_cancel₀ hne ?_
    linear_combination h2 - (s' : ℝ) * h1
  refine ⟨?_, Subtype.ext hss⟩
  rw [← hss] at h1
  have := mul_right_cancel₀ hs h1
  exact_mod_cast add_right_cancel this

/-! ### One step -/

/-- The cell of order `N` containing a cell of order `k * N`. -/
private theorem cell_sub {N k i : ℕ} (hN : 0 < N) (hk : 0 < k) :
    ((i / k : ℕ) : ℝ) / N ≤ (i : ℝ) / (k * N : ℕ) ∧
      ((i : ℝ) + 1) / (k * N : ℕ) ≤ (((i / k : ℕ) : ℝ) + 1) / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  have h1 : (((i / k : ℕ) : ℝ)) * k ≤ i := by exact_mod_cast Nat.div_mul_le_self i k
  have h2 : (i : ℝ) + 1 ≤ (((i / k : ℕ) : ℝ) + 1) * k := by
    have h3 : i + 1 ≤ (i / k + 1) * k := by
      have h4 := Nat.div_add_mod i k
      have h5 := Nat.mod_lt i hk
      nlinarith
    exact_mod_cast h3
  push_cast
  constructor
  · rw [div_le_div_iff₀ hN' (by positivity)]; nlinarith
  · rw [div_le_div_iff₀ (by positivity) hN']; nlinarith

/-- Intervals of length `1 / N` with a common point inside one of them. -/
private theorem cell_eq {N i j : ℕ} (hN : 0 < N) {t : ℝ}
    (h : t ∈ Ioo ((i : ℝ) / N) ((i + 1) / N)) (h' : t ∈ Icc ((j : ℝ) / N) ((j + 1) / N)) :
    j = i := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have h1 : (i : ℝ) < j + 1 := lt_of_mul_lt_mul_right (a := (N : ℝ)⁻¹)
    (by simpa [div_eq_mul_inv] using h.1.trans_le h'.2) (by positivity)
  have h2 : (j : ℝ) < i + 1 := lt_of_mul_lt_mul_right (a := (N : ℝ)⁻¹)
    (by simpa [div_eq_mul_inv] using h'.1.trans_lt h.2) (by positivity)
  have h1 : i < j + 1 := by exact_mod_cast h1
  have h2 : j < i + 1 := by exact_mod_cast h2
  omega

/-- Every time lies in a cell. -/
public theorem exists_cell {N : ℕ} (hN : 0 < N) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) :
    ∃ i < N, t ∈ Icc ((i : ℝ) / N) ((i + 1) / N) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  rcases ht.2.eq_or_lt with rfl | h
  · refine ⟨N - 1, by omega, ?_⟩
    have : ((N - 1 : ℕ) : ℝ) = N - 1 := by rw [Nat.cast_sub hN]; simp
    rw [this]
    exact ⟨(div_le_one hN').2 (by linarith), by rw [sub_add_cancel, div_self hN'.ne']⟩
  · refine ⟨⌊t * N⌋₊, ?_, ?_, ?_⟩
    · rw [Nat.floor_lt (mul_nonneg ht.1 hN'.le)]; nlinarith
    · rw [div_le_iff₀ hN']; exact Nat.floor_le (mul_nonneg ht.1 hN'.le)
    · rw [le_div_iff₀ hN']; exact (Nat.lt_floor_add_one _).le

/-- The interval of times is convex. -/
private theorem mix_mem {c d x y : ℝ} (hx : x ∈ Icc c d) (hy : y ∈ Icc c d) (s : unitInterval) :
    (1 - s) * x + s * y ∈ Icc c d :=
  (convex_Icc c d) hx hy (sub_nonneg.2 s.property.2) s.property.1 (sub_add_cancel _ _)

/-- The data of the ties between two stages. -/
private structure Ties (φ : ℝ → ℝ) (n N k L : ℕ) (G : ℕ → Set Seq) where
  b : ℕ → ℝ
  v : ℕ → ℕ → ℝ
  γ : ℕ → ℕ → unitInterval → Seq
  cont : ∀ i l, Continuous (γ i l)
  b_mem : ∀ i < k * N, b i ∈ Icc (0 : ℝ) 1 ∧
    φ (b i) ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ))
  v_mem : ∀ i < k * N, ∀ l, v i l ∈ Icc (0 : ℝ) 1 ∧
    φ (v i l) ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ))
  v_near : ∀ i < k * N, ∀ l : ℕ, l < L → (∃ q ∈ Icc ((l : ℝ) / L) ((l + 1) / L),
    φ q ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ))) →
      v i l ∈ Icc ((l : ℝ) / L) ((l + 1) / L)
  source : ∀ i < k * N, ∀ l, γ i l 0 = tr n (arc φ (b i))
  target : ∀ i < k * N, ∀ l, γ i l 1 = tr n (arc φ (v i l))
  range_eq : ∀ i < k * N, ∀ l, range (γ i l) = G (i / k)

private theorem exists_ties {φ : ℝ → ℝ} (honto : Icc (0 : ℝ) 1 ⊆ φ '' Icc 0 1) {n N k L : ℕ}
    (hL : 0 < L) (hk : 0 < k) {G : ℕ → Set Seq} (hG : Stage φ n N G) :
    Nonempty (Ties φ n N k L G) := by
  classical
  have hN := hG.pos
  have hkN : (0 : ℝ) < (k * N : ℕ) := by exact_mod_cast Nat.mul_pos hk hN
  have hL' : (0 : ℝ) < L := by exact_mod_cast hL
  have hb (i : ℕ) : ∃ b, i < k * N → b ∈ Icc (0 : ℝ) 1 ∧
      φ b ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ)) := by
    by_cases hi : i < k * N
    · obtain ⟨b, hb, hb'⟩ := honto (show (i : ℝ) / (k * N : ℕ) ∈ Icc (0 : ℝ) 1 from
        ⟨by positivity, (div_le_one hkN).2 (by exact_mod_cast hi.le)⟩)
      exact ⟨b, fun _ ↦ ⟨hb, by rw [hb']; exact ⟨le_rfl, by gcongr; linarith⟩⟩⟩
    · exact ⟨0, fun h ↦ absurd h hi⟩
  choose b hb using hb
  have hv (i l : ℕ) : ∃ v, i < k * N → (v ∈ Icc (0 : ℝ) 1 ∧
      φ v ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ))) ∧
      ((∃ q ∈ Icc (0 : ℝ) 1 ∩ Icc ((l : ℝ) / L) ((l + 1) / L),
        φ q ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ))) →
          v ∈ Icc ((l : ℝ) / L) ((l + 1) / L)) := by
    by_cases h : ∃ q ∈ Icc (0 : ℝ) 1 ∩ Icc ((l : ℝ) / L) ((l + 1) / L),
        φ q ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ))
    · obtain ⟨q, hq, hq'⟩ := h
      exact ⟨q, fun _ ↦ ⟨⟨hq.1, hq'⟩, fun _ ↦ hq.2⟩⟩
    · exact ⟨b i, fun hi ↦ ⟨hb i hi, fun h' ↦ absurd h' h⟩⟩
  choose v hv using hv
  have hγ (i l : ℕ) : ∃ γ : unitInterval → Seq, Continuous γ ∧ (i < k * N →
      γ 0 = tr n (arc φ (b i)) ∧ γ 1 = tr n (arc φ (v i l)) ∧ range γ = G (i / k)) := by
    by_cases hi : i < k * N
    · have hik : i / k < N := (Nat.div_lt_iff_lt_mul hk).2 (by rwa [mul_comm] at hi)
      obtain ⟨h1, h2⟩ := cell_sub (i := i) hN hk
      obtain ⟨γ, hγ⟩ := (hG.good _ hik).2 _
        (hG.arc_mem _ (hb i hi).1 _ hik ⟨h1.trans (hb i hi).2.1, (hb i hi).2.2.trans h2⟩) _
        (hG.arc_mem _ (hv i l hi).1.1 _ hik
          ⟨h1.trans (hv i l hi).1.2.1, (hv i l hi).1.2.2.trans h2⟩)
      exact ⟨γ, γ.continuous, fun _ ↦ ⟨γ.source, γ.target, hγ⟩⟩
    · exact ⟨fun _ ↦ 0, continuous_const, fun h ↦ absurd h hi⟩
  choose γ hγc hγ using hγ
  refine ⟨⟨b, v, γ, hγc, hb, fun i hi l ↦ (hv i l hi).1, fun i hi l hl h ↦ (hv i l hi).2 ?_,
    fun i hi l ↦ (hγ i l hi).1, fun i hi l ↦ (hγ i l hi).2.1, fun i hi l ↦ (hγ i l hi).2.2⟩⟩
  obtain ⟨q, hq, hq'⟩ := h
  refine ⟨q, ⟨⟨le_trans (by positivity) hq.1, hq.2.trans ?_⟩, hq⟩, hq'⟩
  exact (div_le_one hL').2 (by exact_mod_cast Nat.succ_le_of_lt hl)

namespace Ties

variable {φ : ℝ → ℝ} {n N k L : ℕ} {G : ℕ → Set Seq}

/-- The tie of the cell `i` and the strand `l`. -/
private noncomputable def E (T : Ties φ n N k L G) (i l : ℕ) (s : unitInterval) : Seq :=
  tie φ n (i * L + l) (T.b i) (T.v i l) (T.γ i l s) s

/-- The strand `l` lies in part over the cell `i`. -/
private def Meets (φ : ℝ → ℝ) (N L i l : ℕ) : Prop :=
  ∃ q ∈ Icc ((l : ℝ) / L) ((l + 1) / L), φ q ∈ Icc ((i : ℝ) / N) ((i + 1) / N)

/-- The set of the new stage over the cell `i`. -/
private noncomputable def new (T : Ties φ n N k L G) (i : ℕ) : Set Seq :=
  ⋃ l < L, (range (T.E i l) ∪ {x | Meets φ (k * N) L i l ∧
    ∃ q ∈ Icc ((l : ℝ) / L) ((l + 1) / L), x = tr (n + 1) (arc φ q)})

private theorem continuous_E (T : Ties φ n N k L G) (i l : ℕ) : Continuous (T.E i l) :=
  continuous_tie (T.cont i l)

private theorem E_zero (T : Ties φ n N k L G) {i : ℕ} (hi : i < k * N) (l : ℕ) :
    T.E i l 0 = tr (n + 1) (arc φ (T.b i)) := by
  unfold E; rw [T.source i hi]; exact tie_end (by simp) (by simp)

private theorem E_one (T : Ties φ n N k L G) {i : ℕ} (hi : i < k * N) (l : ℕ) :
    T.E i l 1 = tr (n + 1) (arc φ (T.v i l)) := by
  unfold E; rw [T.target i hi]; exact tie_end (by simp) (by simp)

private theorem γ_mem (T : Ties φ n N k L G) {i : ℕ} (hi : i < k * N) (l : ℕ)
    (s : unitInterval) : T.γ i l s ∈ G (i / k) := T.range_eq i hi l ▸ mem_range_self s

private theorem div_lt {N k i : ℕ} (hk : 0 < k) (hi : i < k * N) : i / k < N :=
  (Nat.div_lt_iff_lt_mul hk).2 (by rwa [mul_comm] at hi)

private theorem tr_E (T : Ties φ n N k L G) (hG : Stage φ n N G) (hk : 0 < k) {i : ℕ}
    (hi : i < k * N) (l : ℕ) (s : unitInterval) : tr n (T.E i l s) = T.γ i l s :=
  tr_tie (hG.supp _ (div_lt hk hi) _ (T.γ_mem hi l s))

private theorem time_E (T : Ties φ n N k L G) {i : ℕ} (hi : i < k * N) (l : ℕ)
    (s : unitInterval) :
    time (n + 1) (T.E i l s) ∈ Icc ((i : ℝ) / (k * N : ℕ)) ((i + 1) / (k * N : ℕ)) := by
  unfold E; rw [tie_time]
  exact mix_mem (T.b_mem i hi).2 (T.v_mem i hi l).2 s

private theorem strand_sub {l : ℕ} (hl : l < L) :
    Icc ((l : ℝ) / L) ((l + 1) / L) ⊆ Icc (0 : ℝ) 1 := by
  have hL : (0 : ℝ) < L := by exact_mod_cast (Nat.zero_le l).trans_lt hl
  exact Icc_subset_Icc (by positivity)
    ((div_le_one hL).2 (by exact_mod_cast Nat.succ_le_of_lt hl))

private theorem mem_new (T : Ties φ n N k L G) {i : ℕ} {x : Seq} (hx : x ∈ T.new i) :
    (∃ l < L, ∃ s, x = T.E i l s) ∨ ∃ l < L, Meets φ (k * N) L i l ∧
      ∃ q ∈ Icc ((l : ℝ) / L) ((l + 1) / L), x = tr (n + 1) (arc φ q) := by
  obtain ⟨l, hl, ⟨s, rfl⟩ | h⟩ := mem_iUnion₂.1 hx
  · exact Or.inl ⟨l, hl, s, rfl⟩
  · exact Or.inr ⟨l, hl, h⟩

private theorem stage (T : Ties φ n N k L G) (hG : Stage φ n N G) (hφ : Continuous φ)
    (hL : 0 < L) (hk : 0 < k)
    (hosc : ∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc (0 : ℝ) 1, |x - y| ≤ 1 / L →
      |φ x - φ y| ≤ 1 / (k * N : ℕ)) : Stage φ (n + 1) (k * N) T.new where
  pos := Nat.mul_pos hk hG.pos
  good i hi := by
    refine good_iUnion (c := tr (n + 1) (arc φ (T.b i))) hL fun l hl ↦ ⟨?_, Or.inl
      ⟨0, T.E_zero hi l⟩⟩
    by_cases h : Meets φ (k * N) L i l
    · refine (good_range (T.continuous_E i l)).union (c := tr (n + 1) (arc φ (T.v i l))) ?_
        ⟨1, T.E_one hi l⟩ ⟨h, _, T.v_near i hi l hl h, rfl⟩
      have hL' : (0 : ℝ) < L := by exact_mod_cast hL
      convert! good_range (f := fun s : unitInterval ↦
        tr (n + 1) (arc φ (((l : ℝ) + s) / L))) ?_ using 1
      · ext x
        constructor
        · rintro ⟨-, q, hq, rfl⟩
          refine ⟨⟨q * L - l, ?_, ?_⟩, ?_⟩
          · have := (div_le_iff₀ hL').1 hq.1; linarith
          · have := (le_div_iff₀ hL').1 hq.2; linarith
          · change tr (n + 1) (arc φ ((l + (q * L - l)) / L)) = _
            rw [add_sub_cancel, mul_div_cancel_right₀ _ hL'.ne']
        · rintro ⟨s, rfl⟩
          exact ⟨h, _, ⟨by gcongr; linarith [s.property.1], by gcongr; exact s.property.2⟩, rfl⟩
      · exact (continuous_tr _).comp ((continuous_arc hφ).comp (by fun_prop))
    · have : {x | Meets φ (k * N) L i l ∧
          ∃ q ∈ Icc ((l : ℝ) / L) ((l + 1) / L), x = tr (n + 1) (arc φ q)} = ∅ :=
        eq_empty_of_forall_notMem fun x hx ↦ h hx.1
      rw [this, union_empty]
      exact good_range (T.continuous_E i l)
  time_near i hi x hx := by
    have hpos : (0 : ℝ) < (k * N : ℕ) := by exact_mod_cast Nat.mul_pos hk hG.pos
    have hdiv : ((i : ℝ) + 1) / (k * N : ℕ) = i / (k * N : ℕ) + 1 / (k * N : ℕ) := add_div _ _ _
    have h3 : (3 : ℝ) / (k * N : ℕ) = 3 * (1 / (k * N : ℕ)) := by ring
    have h1 : 0 < 1 / ((k * N : ℕ) : ℝ) := by positivity
    rw [h3, abs_le]
    rcases T.mem_new hx with ⟨l, -, s, rfl⟩ | ⟨l, hl, h, q, hq, rfl⟩
    · have := T.time_E hi l s
      rw [hdiv] at this
      constructor <;> linarith [this.1, this.2]
    · have h2 := T.v_near i hi l hl h
      have h4 := (T.v_mem i hi l).2
      have h5 : |q - T.v i l| ≤ 1 / L := by
        have : ((l : ℝ) + 1) / L = l / L + 1 / L := add_div _ _ _
        rw [this] at hq h2
        rw [abs_le]; constructor <;> linarith [hq.1, hq.2, h2.1, h2.2]
      have h6 := abs_le.1 (hosc q (strand_sub hl hq) _ (T.v_mem i hi l).1 h5)
      rw [hdiv] at h4
      rw [time_tr le_rfl]
      change _ ≤ φ q - _ ∧ φ q - _ ≤ _
      constructor <;> linarith [h4.1, h4.2, h6.1, h6.2]
  arc_mem q hq i hi hφq := by
    obtain ⟨l, hl, hql⟩ := exists_cell hL hq
    exact mem_iUnion₂.2 ⟨l, hl, Or.inr ⟨⟨q, hql, hφq⟩, q, hql, rfl⟩⟩
  supp i hi x hx := by
    rcases T.mem_new hx with ⟨l, -, s, rfl⟩ | ⟨l, hl, h, q, hq, rfl⟩
    · exact tr_succ_tie (hG.supp _ (div_lt hk hi) _ (T.γ_mem hi l s))
    · exact tr_tr le_rfl _

/-- The point `x` retracts to the parameter `r`, when the ties are cut at the parameters `S`. -/
private def Ret (T : Ties φ n N k L G) (S : ℕ → ℕ → unitInterval) (x : Seq) (r : ℝ) : Prop :=
  (∃ q ∈ Icc (0 : ℝ) 1, x = tr (n + 1) (arc φ q) ∧ r = q) ∨
    ∃ i < k * N, ∃ l < L, ∃ s, x = T.E i l s ∧ (s < S i l ∧ r = T.b i ∨ S i l < s ∧ r = T.v i l)

private theorem Ret.of_end {T : Ties φ n N k L G} {S : ℕ → ℕ → unitInterval} {i l : ℕ}
    (hi : i < k * N) {s : unitInterval} {r : ℝ} (hs : (s : ℝ) * (1 - s) = 0)
    (h : s < S i l ∧ r = T.b i ∨ S i l < s ∧ r = T.v i l) :
    T.E i l s = tr (n + 1) (arc φ r) := by
  rcases mul_eq_zero.1 hs with h' | h'
  · obtain rfl : s = 0 := Subtype.ext h'
    rcases h with ⟨-, rfl⟩ | ⟨h, -⟩
    · exact T.E_zero hi l
    · exact absurd h (not_lt.2 unitInterval.nonneg')
  · obtain rfl : s = 1 := Subtype.ext (by change (s : ℝ) = 1; linarith)
    rcases h with ⟨h, -⟩ | ⟨-, rfl⟩
    · exact absurd h (not_lt.2 unitInterval.le_one')
    · exact T.E_one hi l

private theorem Ret.unique {T : Ties φ n N k L G} {S : ℕ → ℕ → unitInterval} {x : Seq}
    {r r' : ℝ} (h : T.Ret S x r) (h' : T.Ret S x r') : r = r' := by
  have key {i l : ℕ} (hi : i < k * N) {s : unitInterval} {r r' : ℝ} (hx : x = T.E i l s)
      (h : s < S i l ∧ r = T.b i ∨ S i l < s ∧ r = T.v i l) (hq : x = tr (n + 1) (arc φ r')) :
      r = r' := by
    have h0 := tie_eq_arc (hx ▸ hq : tie _ _ _ _ _ _ _ = _)
    exact arc_injective ((Ret.of_end hi h0 h).symm.trans (hx ▸ hq))
  rcases h with ⟨q, -, hx, rfl⟩ | ⟨i, hi, l, hl, s, hx, h⟩
  · rcases h' with ⟨q', -, hx', rfl⟩ | ⟨i, hi, l, hl, s, hx', h⟩
    · exact arc_injective (hx.symm.trans hx')
    · exact (key hi hx' h hx).symm
  · rcases h' with ⟨q', -, hx', rfl⟩ | ⟨i', hi', l', hl', s', hx', h'⟩
    · exact key hi hx h hx'
    · by_cases h0 : (s : ℝ) * (1 - s) = 0
      · exact (key hi' hx' h' (hx.trans (Ret.of_end hi h0 h))).symm
      · obtain ⟨hc, rfl⟩ := tie_eq_tie
          (hx.symm.trans hx' : tie _ _ _ _ _ _ _ = tie _ _ _ _ _ _ _) h0
        have hL : 0 < L := (Nat.zero_le l).trans_lt hl
        obtain rfl : i = i' := by
          have := congrArg (· / L) hc
          simpa [Nat.add_div_of_dvd_right, Nat.mul_add_div, mul_comm _ L, Nat.div_eq_of_lt hl,
            Nat.div_eq_of_lt hl', Nat.mul_add_div hL] using this
        obtain rfl : l = l' := by omega
        rcases h with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;> rcases h' with ⟨h2, rfl⟩ | ⟨h2, rfl⟩
        · rfl
        · exact absurd h1 h2.not_gt
        · exact absurd h1 h2.not_gt
        · rfl

private theorem step (T : Ties φ n N k L G) (hG : Stage φ n N G) (hφ : Continuous φ)
    (hk : 0 < k) (hφ01 : ∀ q ∈ Icc (0 : ℝ) 1, φ q ∈ Icc (0 : ℝ) 1) :
    Step φ n N G (k * N) T.new where
  map x hx := by
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 hx
    rcases T.mem_new hx with ⟨l, -, s, rfl⟩ | ⟨l, hl, h, q, hq, rfl⟩
    · rw [T.tr_E hG hk hi]
      exact mem_iUnion₂.2 ⟨_, div_lt hk hi, T.γ_mem hi l s⟩
    · rw [tr_tr (Nat.le_succ n)]
      obtain ⟨j, hj, hφj⟩ := exists_cell hG.pos (hφ01 q (strand_sub hl hq))
      exact mem_iUnion₂.2 ⟨j, hj, hG.arc_mem q (strand_sub hl hq) j hj hφj⟩
  time_near x hx := by
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 hx
    have hpos : (0 : ℝ) < N := by exact_mod_cast hG.pos
    rcases T.mem_new hx with ⟨l, -, s, rfl⟩ | ⟨l, hl, h, q, hq, rfl⟩
    · have h1 := T.time_E hi l s
      have h2 := hG.time_near _ (div_lt hk hi) _ (T.γ_mem hi l s)
      rw [← T.tr_E hG hk hi, time_tr le_rfl] at h2
      obtain ⟨h3, h4⟩ := cell_sub (i := i) hG.pos hk
      rw [add_div _ _ (N : ℝ)] at h4
      have h5 : (4 : ℝ) / N = 3 / N + 1 / N := by ring
      have h6 := abs_le.1 h2
      have h7 : 0 < 1 / (N : ℝ) := by positivity
      rw [h5, abs_le]
      constructor <;> linarith [h1.1, h1.2, h6.1, h6.2]
    · rw [time_tr le_rfl, time_tr (Nat.le_succ n)]
      change |φ q - φ q| ≤ _
      rw [sub_self, abs_zero]; positivity
  retract i hi p hp := by
    classical
    have hS (j l : ℕ) : ∃ s, j < k * N → j / k = i → T.γ j l s = p := by
      by_cases hj : j < k * N ∧ j / k = i
      · have : p ∈ range (T.γ j l) := by rw [T.range_eq j hj.1, hj.2]; exact hp
        obtain ⟨s, hs⟩ := this
        exact ⟨s, fun _ _ ↦ hs⟩
      · exact ⟨0, fun h h' ↦ absurd ⟨h, h'⟩ hj⟩
    choose S hS using hS
    let Y : Set Seq := {x | x ∈ carrier (k * N) T.new ∧ tr n x ≠ p ∧
      time (n + 1) x ∈ Ioo ((i : ℝ) / N) ((i + 1) / N)}
    have hne {x : Seq} (hx : x ∈ Y) {j l : ℕ} (hj : j < k * N) {s : unitInterval}
        (hxs : x = T.E j l s) : s ≠ S j l := by
      rintro rfl
      have h1 := T.time_E hj l (S j l)
      obtain ⟨h3, h4⟩ := cell_sub (i := j) hG.pos hk
      have h5 : j / k = i := cell_eq hG.pos (hxs ▸ hx.2.2) ⟨h3.trans h1.1, h1.2.trans h4⟩
      refine hx.2.1 ?_
      rw [hxs, T.tr_E hG hk hj]; exact hS j l hj h5
    have hex (x : Seq) : ∃ r, x ∈ Y → T.Ret S x r := by
      by_cases hx : x ∈ Y
      · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx.1
        rcases T.mem_new hxj with ⟨l, hl, s, hxs⟩ | ⟨l, hl, h, q, hq, hxq⟩
        · rcases (hne hx hj hxs).lt_or_gt with h | h
          · exact ⟨_, fun _ ↦ Or.inr ⟨j, hj, l, hl, s, hxs, Or.inl ⟨h, rfl⟩⟩⟩
          · exact ⟨_, fun _ ↦ Or.inr ⟨j, hj, l, hl, s, hxs, Or.inr ⟨h, rfl⟩⟩⟩
        · exact ⟨q, fun _ ↦ Or.inl ⟨q, strand_sub hl hq, hxq, rfl⟩⟩
      · exact ⟨0, fun h ↦ absurd h hx⟩
    choose ρ hρ using hex
    refine ⟨ρ, ?_, fun x hx hxp hxt ↦ ?_⟩
    · change ContinuousOn ρ Y
      rw [continuousOn_iff_isClosed]
      intro F hF
      let P (j l : ℕ) : Set Seq := (if T.b j ∈ F then T.E j l '' Iic (S j l) else ∅) ∪
        if T.v j l ∈ F then T.E j l '' Ici (S j l) else ∅
      have hP (j l : ℕ) : IsClosed (P j l) := by
        refine IsClosed.union ?_ ?_ <;> split_ifs
        · exact (isClosed_Iic.isCompact.image (T.continuous_E j l)).isClosed
        · exact isClosed_empty
        · exact (isClosed_Ici.isCompact.image (T.continuous_E j l)).isClosed
        · exact isClosed_empty
      refine ⟨(fun q ↦ tr (n + 1) (arc φ q)) '' (Icc 0 1 ∩ F) ∪
        ⋃ j ∈ Finset.range (k * N), ⋃ l ∈ Finset.range L, P j l, ?_, ?_⟩
      · exact (((isCompact_Icc.inter_right hF).image ((continuous_tr _).comp
          (continuous_arc hφ))).isClosed).union (isClosed_biUnion_finset fun j _ ↦
            isClosed_biUnion_finset fun l _ ↦ hP j l)
      · ext x
        refine and_congr_left fun hx ↦ ⟨fun hF ↦ ?_, fun h ↦ ?_⟩
        · have hF : ρ x ∈ F := hF
          rcases hρ x hx with ⟨q, hq, hxq, hr⟩ | ⟨j, hj, l, hl, s, hxs, h⟩
          · exact Or.inl ⟨q, ⟨hq, hr ▸ hF⟩, hxq.symm⟩
          · refine Or.inr (mem_iUnion₂.2 ⟨j, Finset.mem_range.2 hj, mem_iUnion₂.2
              ⟨l, Finset.mem_range.2 hl, ?_⟩⟩)
            rcases h with ⟨h, hr⟩ | ⟨h, hr⟩
            · left; rw [ite_eq_left (hr ▸ hF)]; exact ⟨s, h.le, hxs.symm⟩
            · right; rw [ite_eq_left (hr ▸ hF)]; exact ⟨s, h.le, hxs.symm⟩
        · change ρ x ∈ F
          rcases h with ⟨q, ⟨hq, hqF⟩, hxq⟩ | h
          · rwa [(hρ x hx).unique (Or.inl ⟨q, hq, hxq.symm, rfl⟩)]
          · obtain ⟨j, hj, h⟩ := mem_iUnion₂.1 h
            obtain ⟨l, hl, h⟩ := mem_iUnion₂.1 h
            have hj := Finset.mem_range.1 hj
            have hl := Finset.mem_range.1 hl
            rcases h with h | h
            · split_ifs at h with hb
              · obtain ⟨s, hs, hxs⟩ := h
                rwa [(hρ x hx).unique (Or.inr ⟨j, hj, l, hl, s, hxs.symm,
                  Or.inl ⟨lt_of_le_of_ne hs (hne hx hj hxs.symm), rfl⟩⟩)]
              · exact absurd h (notMem_empty x)
            · split_ifs at h with hb
              · obtain ⟨s, hs, hxs⟩ := h
                rwa [(hρ x hx).unique (Or.inr ⟨j, hj, l, hl, s, hxs.symm,
                  Or.inr ⟨lt_of_le_of_ne hs (hne hx hj hxs.symm).symm, rfl⟩⟩)]
              · exact absurd h (notMem_empty x)
    · have hpos : (0 : ℝ) < (k * N : ℕ) := by exact_mod_cast Nat.mul_pos hk hG.pos
      rcases hρ x ⟨hx, hxp, hxt⟩ with ⟨q, hq, hxq, hr⟩ | ⟨j, hj, l, hl, s, hxs, h⟩
      · rw [hr, hxq, time_tr le_rfl]
        refine ⟨hq, ?_⟩
        change |φ q - φ q| ≤ _
        rw [sub_self, abs_zero]; positivity
      · have h1 := T.time_E hj l s
        have h2 : ρ x ∈ Icc (0 : ℝ) 1 ∧
            φ (ρ x) ∈ Icc ((j : ℝ) / (k * N : ℕ)) ((j + 1) / (k * N : ℕ)) := by
          rcases h with ⟨-, hr⟩ | ⟨-, hr⟩
          · rw [hr]; exact T.b_mem j hj
          · rw [hr]; exact T.v_mem j hj l
        rw [hxs] at h2 ⊢
        rw [add_div] at h1 h2
        refine ⟨h2.1, abs_le.2 ⟨?_, ?_⟩⟩ <;> linarith [h1.1, h1.2, h2.2.1, h2.2.2]

end Ties

/-- Each stage has a next one, with cells smaller by a given factor. -/
public theorem exists_step {φ : ℝ → ℝ} (hφ : Continuous φ) (h01 : φ '' Icc 0 1 = Icc 0 1)
    {n N : ℕ} {G : ℕ → Set Seq} (hG : Stage φ n N G) {k : ℕ} (hk : 0 < k) :
    ∃ G', Stage φ (n + 1) (k * N) G' ∧ Step φ n N G (k * N) G' := by
  have hpos : (0 : ℝ) < (k * N : ℕ) := by exact_mod_cast Nat.mul_pos hk hG.pos
  obtain ⟨δ, hδ, H⟩ := Metric.uniformContinuousOn_iff_le.1
    (isCompact_Icc.uniformContinuousOn_of_continuous hφ.continuousOn) (1 / (k * N : ℕ))
    (by positivity)
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
  obtain ⟨T⟩ := exists_ties (k := k) (L := m + 1) h01.ge m.succ_pos hk hG
  exact ⟨T.new, T.stage hG hφ m.succ_pos hk fun x hx y hy hxy ↦ H x hx y hy
    (hxy.trans (by push_cast; exact hm.le)),
    T.step hG hφ hk fun q hq ↦ h01 ▸ mem_image_of_mem φ hq⟩

end TopologyByExample.OpenProblems.Resolved.TieStage
