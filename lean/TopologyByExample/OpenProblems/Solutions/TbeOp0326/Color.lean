/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0326.Interface
import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
import TopologyByExample.Spaces.MooreLSpace.Space

/-!
# A coloring with row-dependent bounds

Shani's *On Moore's partition*, Theorem 7 and Proposition 16, concern a fixed
number of columns. Here the number of columns may vary, provided it is at most
the degree of each row.

Each row has a sequence of tests, each with one circle frequency per unit of
degree. The first successful test selects a function of the column. Countably
many such functions suffice to prescribe all finite patterns. Each earlier test
can be made to fail in all columns by avoiding finitely many small balls. For
the desired test we use a different frequency for each column. Uniform Kronecker
approximation and the common increment from Moore's oscillation lemma realize
all these choices at once.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

open MooreLSpace

namespace RowCoding

/-- Countably many functions suffice to extend any prescription on finitely
many distinct ordinals. For each pair of columns, record one bit position
distinguishing them, then use a lookup table on this finite collection of bits. -/
private theorem exists_table (D : Type) [Finite D] [Nonempty D] :
    ∃ p : ℕ → Ω → D, ∀ (l : ℕ) (b : Fin l → Ω), Function.Injective b →
      ∀ v : Fin l → D, ∃ t, ∀ j, p t (b j) = v j := by
  classical
  obtain ⟨z⟩ : Nonempty (Ω ↪ (ℕ → Bool)) := by
    apply (Cardinal.le_def _ _).mp
    change Cardinal.mk (Ordinal.omega.{0} 1).ToType ≤ _
    rw [Cardinal.mk_toType, Ordinal.card_omega, ← Cardinal.power_def, Cardinal.mk_bool,
      Cardinal.mk_nat, Cardinal.two_power_aleph0]
    exact Cardinal.aleph_one_le_continuum
  let Code := Σ n : ℕ, (Fin n × Fin n → ℕ) × ((Fin n × Fin n → Bool) → D)
  obtain ⟨d⟩ := ‹Nonempty D›
  have : Nonempty Code := ⟨⟨0, fun _ ↦ 0, fun _ ↦ d⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Code
  refine ⟨fun t β ↦ (e t).2.2 (fun r ↦ z β ((e t).2.1 r)), ?_⟩
  intro l b hb v
  have sep (r : Fin l × Fin l) :
      ∃ m : ℕ, r.1 ≠ r.2 → z (b r.1) m ≠ z (b r.2) m := by
    by_cases h : r.1 = r.2
    · exact ⟨0, fun hn ↦ (hn h).elim⟩
    obtain ⟨m, hm⟩ := Function.ne_iff.mp (z.injective.ne (hb.ne h))
    exact ⟨m, fun _ ↦ hm⟩
  choose m hm using sep
  let f : Fin l → Fin l × Fin l → Bool := fun j r ↦ z (b j) (m r)
  have hf : Function.Injective f := by
    intro i j hij
    by_contra h
    exact hm (i, j) h (congrFun hij (i, j))
  obtain ⟨t, ht⟩ := he ⟨l, m, Function.extend f v (fun _ ↦ d)⟩
  refine ⟨t, fun j ↦ ?_⟩
  dsimp only
  rw [ht]
  exact hf.extend_apply v (fun _ ↦ d) j

/-- Countable pigeonhole for blocks lying above arbitrary bounds. -/
private theorem thin {l : ℕ} {A : Set (Fin l → Ω)} {I : Type} [Countable I]
    (hA : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (P : I → (Fin l → Ω) → Prop)
    (hP : ∀ a ∈ A, ∃ t, P t a) :
    ∃ t, ∀ γ, ∃ a ∈ {a ∈ A | P t a}, ∀ i, γ < a i := by
  choose a ha hgt using hA
  choose t ht using fun γ ↦ hP (a γ) (ha γ)
  obtain ⟨s, hs⟩ := exists_not_bddAbove_fiber (S := univ) not_bddAbove_univ t
  refine ⟨s, fun γ ↦ ?_⟩
  obtain ⟨δ, ⟨-, he⟩, hδ⟩ := not_bddAbove_iff.mp hs γ
  change t δ = s at he
  exact ⟨a δ, ⟨ha δ, he ▸ ht δ⟩, fun i ↦ hδ.trans (hgt δ i)⟩

/-- Split the countable ordinals into countably many unbounded levels, and
index an independent family of frequencies by row, test and position. -/
private theorem exists_data :
    ∃ (d : Ω → ℕ) (z : Ω × ℕ × ℕ → UnitAddCircle),
      (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧ LinearIndependent ℤ z := by
  obtain ⟨e⟩ : Nonempty (Ω × ℕ ≃ Ω) := Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.mul_eq_left (Cardinal.aleph0_le_mk Ω) (Cardinal.aleph0_le_mk Ω)
        Cardinal.aleph0_ne_zero])
  let f := (Equiv.prodAssoc Ω ℕ ℕ).symm.trans ((e.prodCongr (Equiv.refl ℕ)).trans e)
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  refine ⟨fun α ↦ (e.symm α).2, z ∘ f, ?_, hz.comp f f.injective⟩
  intro n γ
  by_contra! h
  have hb (α : Ω) : e (α, n) ≤ γ := by
    by_contra! ht
    simpa using h (e (α, n)) ht
  have := (OmegaOne.countable_Iic γ).to_subtype
  have hinj : Function.Injective (fun α : Ω ↦ (⟨e (α, n), hb α⟩ : Iic γ)) :=
    fun _ _ he ↦ congrArg Prod.fst (e.injective (congrArg Subtype.val he))
  exact not_countable hinj.countable

/-- A positive radius allowing a translate to avoid at most `n` forbidden
points, with room for a further approximation error of the same radius. -/
private def Avoids (n : ℕ) (ε : ℝ) : Prop :=
  ∀ (l : ℕ), l ≤ n → ∀ p : Fin l → UnitAddCircle, ∃ y : UnitAddCircle,
    ∀ j x, dist x y < ε → ε ≤ dist x (p j)

/-- Choose `n + 1` distinct candidates. If the radius is sufficiently small,
each forbidden point rules out at most one of them. -/
private theorem exists_radius (n : ℕ) : ∃ ε : ℝ, 0 < ε ∧ Avoids n ε := by
  let f : Fin (n + 1) → UnitAddCircle := fun i ↦ Infinite.natEmbedding _ i
  have hf : Function.Injective f := (Infinite.natEmbedding _).injective.comp Fin.val_injective
  let r : Fin (n + 1) × Fin (n + 1) → ℝ := fun q ↦
    if q.1 = q.2 then 1 else dist (f q.1) (f q.2)
  obtain ⟨q, -, hq⟩ := Finset.exists_min_image _ r Finset.univ_nonempty
  have hpos : 0 < r q := by
    unfold r
    split
    · exact one_pos
    · exact dist_pos.mpr (hf.ne ‹_›)
  refine ⟨r q / 4, by positivity, ?_⟩
  intro l hl p
  have hsep : ∃ i, ∀ j, r q / 2 ≤ dist (f i) (p j) := by
    by_contra! h
    choose j hj using h
    obtain ⟨u, v, huv, he⟩ := Fintype.exists_ne_map_eq_of_card_lt j (by
      simpa using Nat.lt_succ_of_le hl)
    have hmin := hq (u, v) (Finset.mem_univ _)
    simp only [r, ite_eq_right huv] at hmin
    have hu := hj u
    rw [he] at hu
    have hdist : r q ≤ dist (f u) (f v) := hmin
    linarith only [hdist, hu, hj v, dist_triangle_right (f u) (f v) (p (j v))]
  obtain ⟨i, hi⟩ := hsep
  refine ⟨f i, fun j x hx ↦ ?_⟩
  linarith only [hi j, hx, dist_triangle_left (f i) (p j) x]

/-- Uniform approximation in finitely many coordinates with individual tolerances. -/
private theorem approximate {I : Type} [Finite I] {z : I → UnitAddCircle}
    (hz : LinearIndependent ℤ z) (ε : I → ℝ) (hε : ∀ i, 0 < ε i) :
    ∃ N : ℕ, ∀ y : I → UnitAddCircle, ∃ m ≤ N, ∀ i, dist (m • z i) (y i) < ε i := by
  let := Fintype.ofFinite I
  let e := Fintype.equivFin I
  let U : Set (Fin (Fintype.card I) → UnitAddCircle) :=
    ⋂ i : I, (fun x ↦ x (e i)) ⁻¹' Metric.ball 0 (ε i)
  have hU : IsOpen U := isOpen_iInter_of_finite fun i ↦
    Metric.isOpen_ball.preimage (continuous_apply (e i))
  have h0 : (0 : Fin (Fintype.card I) → UnitAddCircle) ∈ U :=
    mem_iInter.mpr fun i ↦ Metric.mem_ball_self (hε i)
  obtain ⟨N, hN⟩ := uniformKronecker _ _ (hz.comp _ e.symm.injective) U hU ⟨0, h0⟩
  refine ⟨N, fun y ↦ ?_⟩
  obtain ⟨m, hm, hmem⟩ := hN (fun i ↦ -y (e.symm i))
  refine ⟨m, hm, fun i ↦ ?_⟩
  have h := Metric.mem_ball.mp ((mem_iInter.mp hmem) i)
  rw [← dist_add_left (-y i), neg_add_cancel]
  simpa using h

variable {k l : ℕ} {d : Ω → ℕ} {ε : ℕ → ℝ} {z : Ω × ℕ × ℕ → UnitAddCircle}

/-- The finite torus needed for a block of rows has one frequency for every
row, test up to and including its prescribed test, and position in the row. -/
private theorem approximate_rows (hz : LinearIndependent ℤ z) (hε : ∀ n, 0 < ε n)
    (d : Ω → ℕ) (a : Fin k → Ω) (ha : Function.Injective a) (t : Fin k → ℕ) :
    ∃ N : ℕ, ∀ y : Fin k → ℕ → ℕ → UnitAddCircle, ∃ m ≤ N,
      ∀ i h u, h ≤ t i → u < d (a i) →
        dist (m • z (a i, h, u)) (y i h u) < ε (d (a i)) := by
  let I := Σ i : Fin k, Fin (t i + 1) × Fin (d (a i))
  let f : I → Ω × ℕ × ℕ := fun q ↦ (a q.1, q.2.1, q.2.2)
  have hf : Function.Injective f := by
    rintro ⟨i, h, u⟩ ⟨i', h', u'⟩ he
    have e : i = i' := ha (congrArg Prod.fst he)
    subst i'
    have eh : h = h' := Fin.ext (congrArg (fun q ↦ q.2.1) he)
    have eu : u = u' := Fin.ext (congrArg (fun q ↦ q.2.2) he)
    rw [eh, eu]
  obtain ⟨N, hN⟩ := approximate (hz.comp f hf) (fun q ↦ ε (d (a q.1))) (fun _ ↦ hε _)
  refine ⟨N, fun y ↦ ?_⟩
  obtain ⟨m, hm, hm'⟩ := hN (fun q ↦ y q.1 q.2.1 q.2.2)
  exact ⟨m, hm, fun i h u hh hu ↦ hm' ⟨i, ⟨h, Nat.lt_succ_of_le hh⟩, ⟨u, hu⟩⟩⟩

/-- The test selected on row `α` with oscillation value `q` is the first to
have a frequency that brings the phase near zero, defaulting to zero. -/
private noncomputable def firstTest (d : Ω → ℕ) (ε : ℕ → ℝ)
    (z : Ω × ℕ × ℕ → UnitAddCircle) (α : Ω) (q : ℕ) : ℕ :=
  sInf {h | ∃ u < d α, dist (q • z (α, h, u)) 0 < ε (d α)}

private theorem firstTest_eq {α : Ω} {q t : ℕ}
    (hit : ∃ u < d α, dist (q • z (α, t, u)) 0 < ε (d α))
    (miss : ∀ h < t, ∀ u < d α, ε (d α) ≤ dist (q • z (α, h, u)) 0) :
    firstTest d ε z α q = t := by
  let S := {h | ∃ u < d α, dist (q • z (α, h, u)) 0 < ε (d α)}
  have ht : t ∈ S := hit
  refine le_antisymm (Nat.sInf_le ht) (le_of_not_gt fun h ↦ ?_)
  obtain ⟨u, hu, hx⟩ := Nat.sInf_mem ⟨_, ht⟩
  exact hx.not_ge (miss _ h u hu)

/-- A bound uniform in the whole matrix of initial oscillation values.
Earlier tests avoid all initial phases, while the chosen test targets
column `j` in position `j` of the row. -/
private theorem exists_bound (hz : LinearIndependent ℤ z)
    (hε : ∀ n, 0 < ε n) (havoid : ∀ n, Avoids n (ε n))
    (a : Fin k → Ω) (ha : Function.Injective a) (hd : ∀ i, l ≤ d (a i)) (t : Fin k → ℕ) :
    ∃ N : ℕ, ∀ s : Fin k → Fin l → ℕ, ∃ m ≤ N,
      ∀ i j, firstTest d ε z (a i) (s i j + m) = t i := by
  obtain ⟨N, hN⟩ := approximate_rows hz hε d a ha t
  refine ⟨N, fun s ↦ ?_⟩
  let p : Fin k → ℕ → ℕ → Fin l → UnitAddCircle :=
    fun i h u j ↦ -(s i j • z (a i, h, u))
  choose y hy using fun (i : Fin k) (h u : ℕ) ↦ havoid _ l (hd i) (p i h u)
  let target : Fin k → ℕ → ℕ → UnitAddCircle := fun i h u ↦
    if h = t i then Function.extend Fin.val (p i h u) (fun _ ↦ 0) u else y i h u
  obtain ⟨m, hm, happ⟩ := hN target
  have hdist (i : Fin k) (j : Fin l) (h u : ℕ) :
      dist ((s i j + m) • z (a i, h, u)) 0 =
        dist (m • z (a i, h, u)) (p i h u j) := by
    rw [add_smul]
    simpa [p] using dist_add_left (s i j • z (a i, h, u)) (m • z (a i, h, u))
      (-(s i j • z (a i, h, u)))
  refine ⟨m, hm, fun i j ↦ firstTest_eq ?_ ?_⟩
  · have hj := j.isLt.trans_le (hd i)
    refine ⟨j, hj, ?_⟩
    rw [hdist]
    simpa only [target, ite_true, Fin.val_injective.extend_apply] using happ i (t i) j le_rfl hj
  · intro h hh u hu
    rw [hdist]
    apply hy i h u j
    simpa only [target, ite_eq_right hh.ne] using happ i h u hh.le hu

end RowCoding

open RowCoding

/-- The degree levels are unbounded. On arbitrarily high blocks with sufficiently
large row degrees, the test number can be prescribed on each row of a rectangle.
It depends only on the row and the oscillation count. -/
public theorem exists_rowTests {o : Ω → Ω → ℕ} (ho : BlockOsc o) :
    ∃ (d : Ω → ℕ) (ψ : Ω → ℕ → ℕ),
      (∀ n : ℕ, ∀ γ : Ω, ∃ α, γ < α ∧ n ≤ d α) ∧
      ∀ (k l : ℕ) (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)),
        (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
        (∀ a ∈ A, Function.Injective a) → (∀ a ∈ A, ∀ i, l ≤ d (a i)) →
        ∀ t : Fin k → ℕ, ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧
          ∀ i j, ψ (a i) (o (a i) (b j)) = t i := by
  obtain ⟨d, z, hd, hz⟩ := exists_data
  choose ε hε havoid using exists_radius
  refine ⟨d, firstTest d ε z, hd, ?_⟩
  intro k l A B hA hB hAinj hdeg t
  let P : ℕ → (Fin k → Ω) → Prop := fun N a ↦
    ∀ s : Fin k → Fin l → ℕ, ∃ m ≤ N, ∀ i j, firstTest d ε z (a i) (s i j + m) = t i
  obtain ⟨N, hA'⟩ := thin hA P fun a ha ↦
    exists_bound hz hε havoid a (hAinj a ha) (hdeg a ha) t
  obtain ⟨a, ⟨ha, hN⟩, b, hb, hlt, hosc⟩ := ho k l _ _ hA' hB N
  obtain ⟨m, hm, htest⟩ := hN (fun i j ↦ o (a i) (b 0 j))
  let r : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine ⟨a, ha, b r, hb r, fun i j ↦ hlt i j r, fun i j ↦ ?_⟩
  rw [hosc, show r.val = m from rfl, htest]

/-- Moore's finite block oscillation property gives colorings with a prescribed
finite pattern on any rectangle respecting the degree of each row. -/
public theorem exists_rowPattern (D : Type) [Finite D] [Nonempty D] (h : ∃ c, BlockOsc c) :
    ∃ d : Ω → ℕ, ∃ c : Ω → Ω → D, RowPattern d c := by
  obtain ⟨o, ho⟩ := h
  obtain ⟨d, z, hd, hz⟩ := exists_data
  obtain ⟨p, hp⟩ := exists_table D
  choose ε hε havoid using exists_radius
  refine ⟨d, fun α β ↦ p (firstTest d ε z α (o α β)) β, hd, ?_⟩
  intro k l _ _ A B hA hB hAinj hBinj hdeg M
  let Q : (Fin k → ℕ) → (Fin l → Ω) → Prop :=
    fun t b ↦ ∀ i j, p (t i) (b j) = M i j
  obtain ⟨t, hB'⟩ := thin hB Q fun b hb ↦
    Classical.skolem.mp fun i ↦ hp l b (hBinj b hb) (M i)
  let P : ℕ → (Fin k → Ω) → Prop := fun N a ↦
    ∀ s : Fin k → Fin l → ℕ, ∃ m ≤ N, ∀ i j, firstTest d ε z (a i) (s i j + m) = t i
  obtain ⟨N, hA'⟩ := thin hA P fun a ha ↦
    exists_bound hz hε havoid a (hAinj a ha) (hdeg a ha) t
  obtain ⟨a, ⟨ha, hN⟩, b, hb, hlt, hosc⟩ := ho k l _ _ hA' hB' N
  obtain ⟨m, hm, htest⟩ := hN (fun i j ↦ o (a i) (b 0 j))
  let r : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine ⟨a, ha, b r, (hb r).1, fun i j ↦ hlt i j r, fun i j ↦ ?_⟩
  change p (firstTest d ε z (a i) (o (a i) (b r j))) (b r j) = _
  rw [hosc, show r.val = m from rfl, htest]
  exact (hb r).2 i j

end TopologyByExample.OpenProblems.Solutions.TbeOp0326
