/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixingSystem
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.OpenProblems.Resolved.RankOneWord
import Mathlib.Tactic
import Mathlib.Topology.MetricSpace.PiNat

/-!
# A minimal subshift whose product with its inverse is transitive

The two-sided binary sequences all of whose finite subwords occur in the sequence `word` form a
compact shift-invariant set. Since initial segments of `word` recur with bounded gaps, all forward
and backward orbits are dense. Since there are occurrences whose distances differ by any
prescribed number, the product of the shift with its inverse is topologically transitive.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.RankOneShift

open RankOneWord MixingSystem

/-- The set of sequences whose subwords occur in `word`. -/
@[expose] public def shiftSet : Set (ℤ → Bool) :=
  {ω | ∀ (i : ℤ) (l : ℕ), ∃ p : ℕ, ∀ k < l, ω (i + k) = word (p + k)}

private theorem isOpen_window (ω : ℤ → Bool) (i : ℤ) (l : ℕ) :
    IsOpen {ω' : ℤ → Bool | ∀ k < l, ω' (i + k) = ω (i + k)} := by
  have : {ω' : ℤ → Bool | ∀ k < l, ω' (i + k) = ω (i + k)} =
      ⋂ k ∈ Finset.range l, (fun ω' : ℤ → Bool ↦ ω' (i + (k : ℕ))) ⁻¹' {ω (i + (k : ℕ))} := by
    ext ω'
    simp only [mem_ofPred_eq, mem_iInter, Finset.mem_range, mem_preimage, mem_singleton_iff]
  rw [this]
  exact isOpen_biInter_finset fun k _ ↦ (isOpen_discrete _).preimage (continuous_apply _)

private theorem isClosed_shiftSet : IsClosed shiftSet := by
  refine isClosed_of_closure_subset fun ω hω i l ↦ ?_
  obtain ⟨ω', hω', h⟩ := mem_closure_iff.1 hω _ (isOpen_window ω i l) fun _ _ ↦ rfl
  obtain ⟨p, hp⟩ := h i l
  exact ⟨p, fun k hk ↦ (hω' k hk).symm.trans (hp k hk)⟩

/-- The subshift. -/
@[expose] public def Shift : Type := {ω : ℤ → Bool // ω ∈ shiftSet}

public instance : TopologicalSpace Shift := inferInstanceAs (TopologicalSpace {ω // ω ∈ shiftSet})

public instance : CompactSpace Shift := isCompact_iff_compactSpace.1 isClosed_shiftSet.isCompact

public instance : T2Space Shift := inferInstanceAs (T2Space {ω // ω ∈ shiftSet})

public instance : SecondCountableTopology Shift :=
  inferInstanceAs (SecondCountableTopology {ω // ω ∈ shiftSet})

public instance : TotallyDisconnectedSpace Shift :=
  inferInstanceAs (TotallyDisconnectedSpace {ω // ω ∈ shiftSet})

private def coe (ω : Shift) : ℤ → Bool := Subtype.val ω

private theorem continuous_coe : Continuous coe := continuous_subtypeVal

/-- Open sets contain windows. -/
private theorem exists_window {U : Set Shift} (hU : IsOpen U) {ω : Shift} (hω : ω ∈ U) :
    ∃ M : ℕ, ∀ M' ≥ M, ∀ ω' : Shift, (∀ k < 2 * M' + 1, coe ω' (-M' + (k : ℕ)) =
      coe ω (-M' + (k : ℕ))) → ω' ∈ U := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨I, u, hu, hIO⟩ := isOpen_pi_iff.1 hO ω.val hω
  refine ⟨I.sup Int.natAbs, fun M' hM' ω' h ↦ hIO fun i hi ↦ ?_⟩
  have h1 : i.natAbs ≤ M' := (Finset.le_sup (f := Int.natAbs) hi).trans hM'
  have h2 := h (i + M').toNat (by omega)
  have h3 : -(M' : ℤ) + ((i + M').toNat : ℕ) = i := by omega
  rw [h3] at h2
  have h4 : ω'.val i = ω.val i := h2
  rw [h4]
  exact (hu i hi).2

/-- Each subword of `word` occurs at each place in some element of the subshift. -/
private theorem exists_extension (p₀ l : ℕ) (a : ℤ) :
    ∃ ω : Shift, ∀ k < l, coe ω (a + k) = word (p₀ + k) := by
  obtain ⟨G, hG⟩ := recurrent (p₀ + l)
  choose q hq₁ _hq₂ hq₃ using hG
  let ξ (j : ℕ) : ℤ → Bool := fun i ↦ word (i - a + p₀ + q j).toNat
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  obtain ⟨ω, hω⟩ : ∃ ω, Tendsto ξ U (𝓝 ω) := ⟨_, (U.map ξ).le_nhds_lim⟩
  have hev (i : ℤ) : ∀ᶠ j in U, ξ j i = ω i := by
    have h1 := ((continuous_apply i).tendsto ω).comp hω
    rw [nhds_discrete, tendsto_pure] at h1
    exact h1
  have hall (i : ℤ) (l : ℕ) : ∀ᶠ j in U, ∀ k < l, ξ j (i + k) = ω (i + k) := by
    have := (Finset.eventually_all (Finset.range l)).2 fun k _ ↦ hev (i + k)
    exact this.mono fun j hj k hk ↦ hj k (Finset.mem_range.2 hk)
  have hmem : ω ∈ shiftSet := by
    intro i l
    obtain ⟨j, hj, hj'⟩ := ((hall i l).and
      (hU (eventually_ge_atTop (-(i - a + p₀)).toNat))).exists
    refine ⟨(i - a + p₀ + q j).toNat, fun k hk ↦ ?_⟩
    rw [← hj k hk]
    have := hq₁ j
    change word _ = word _
    congr 1
    omega
  refine ⟨⟨ω, hmem⟩, fun k hk ↦ ?_⟩
  obtain ⟨j, hj⟩ := (hall a l).exists
  change ω _ = _
  rw [← hj k hk, ← hq₃ j (p₀ + k) (by omega)]
  change word _ = word _
  congr 1
  omega

/-- The shift by `n` places. -/
private def sh (n : ℤ) (ω : Shift) : Shift :=
  ⟨fun i ↦ ω.val (i + n), fun i l ↦ by
    obtain ⟨p, hp⟩ := ω.property (i + n) l
    refine ⟨p, fun k hk ↦ ?_⟩
    rw [← hp k hk]
    exact congrArg ω.val (by ring)⟩

private theorem coe_sh (n i : ℤ) (ω : Shift) : coe (sh n ω) i = coe ω (i + n) := rfl

private theorem ext {ω ω' : Shift} (h : ∀ i, coe ω i = coe ω' i) : ω = ω' := Subtype.ext (funext h)

/-- A window of an element of the subshift, as a part of an initial segment of `word`. -/
private theorem window (ω : Shift) (M : ℕ) :
    ∃ p : ℕ, ∀ k < 2 * M + 1, coe ω (-M + (k : ℕ)) = word (p + k) := ω.property _ _

/-- Occurrences of initial segments in elements of the subshift. -/
private theorem occurs (L : ℕ) : ∃ G : ℕ, ∀ (ω : Shift) (i : ℤ), ∃ j, i ≤ j ∧ j ≤ i + G ∧
    ∀ k < L, coe ω (j + k) = word k := by
  obtain ⟨G, hG⟩ := recurrent L
  refine ⟨G, fun ω i ↦ ?_⟩
  obtain ⟨P, hP⟩ := ω.property i (G + L)
  obtain ⟨q, h1, h2, h3⟩ := hG P
  refine ⟨i + (q - P : ℕ), by omega, by omega, fun k hk ↦ ?_⟩
  rw [← h3 k hk, show q + k = P + (q - P + k) by omega, ← hP _ (by omega)]
  exact congrArg ω.val (by push_cast; ring)

/-- Two occurrences of an initial segment at a prescribed distance. -/
private theorem exists_pair {L d P : ℕ} (h : ∀ k < L, word (P + k) = word k ∧
    word (P + d + k) = word k) (a : ℤ) : ∃ ω : Shift, ∀ k < L, coe ω (a + k) = word k ∧
      coe ω (a + d + k) = word k := by
  obtain ⟨ω, hω⟩ := exists_extension P (d + L) a
  refine ⟨ω, fun k hk ↦ ⟨(hω k (by omega)).trans (h k hk).1, ?_⟩⟩
  have := hω (d + k) (by omega)
  rw [← (h k hk).2, Nat.add_assoc, ← this]
  congr 1
  push_cast
  ring

/-- A window of a sequence which starts with an initial segment at a suitable place. -/
private theorem mem_of_occurs {U : Set Shift} {x ω : Shift} {M p L : ℕ} {n : ℤ}
    (hU : ∀ ω' : Shift, (∀ k < 2 * M + 1, coe ω' (-M + (k : ℕ)) = coe x (-M + (k : ℕ))) → ω' ∈ U)
    (hp : ∀ k < 2 * M + 1, coe x (-M + (k : ℕ)) = word (p + k)) (hL : p + (2 * M + 1) ≤ L)
    (hω : ∀ k < L, coe ω (n - M - p + k) = word k) : sh n ω ∈ U := by
  refine hU _ fun k hk ↦ ?_
  rw [hp k hk, ← hω (p + k) (by omega), coe_sh]
  congr 1
  push_cast
  ring

private theorem transitive_aux {U₁ V₁ U₂ V₂ : Set Shift} (hU₁ : IsOpen U₁) (hV₁ : IsOpen V₁)
    (hU₂ : IsOpen U₂) (hV₂ : IsOpen V₂) (hU₁' : U₁.Nonempty) (hV₁' : V₁.Nonempty)
    (hU₂' : U₂.Nonempty) (hV₂' : V₂.Nonempty) :
    ∃ n, (∃ x ∈ U₁, sh n x ∈ V₁) ∧ ∃ y ∈ V₂, sh n y ∈ U₂ := by
  obtain ⟨x₁, hx₁⟩ := hU₁'
  obtain ⟨y₁, hy₁⟩ := hV₁'
  obtain ⟨x₂, hx₂⟩ := hU₂'
  obtain ⟨y₂, hy₂⟩ := hV₂'
  obtain ⟨M₁, hM₁⟩ := exists_window hU₁ hx₁
  obtain ⟨M₂, hM₂⟩ := exists_window hV₁ hy₁
  obtain ⟨M₃, hM₃⟩ := exists_window hU₂ hx₂
  obtain ⟨M₄, hM₄⟩ := exists_window hV₂ hy₂
  set M := M₁ + M₂ + M₃ + M₄
  replace hM₁ := hM₁ M (by omega)
  replace hM₂ := hM₂ M (by omega)
  replace hM₃ := hM₃ M (by omega)
  replace hM₄ := hM₄ M (by omega)
  obtain ⟨p₁, hp₁⟩ := window x₁ M
  obtain ⟨q₁, hq₁⟩ := window y₁ M
  obtain ⟨p₂, hp₂⟩ := window x₂ M
  obtain ⟨q₂, hq₂⟩ := window y₂ M
  set L := p₁ + q₁ + p₂ + q₂ + (2 * M + 1)
  have fin (n : ℤ) (d₁ d₂ P₁ P₂ : ℕ) (hd₁ : (d₁ : ℤ) = n - q₁ + p₁) (hd₂ : (d₂ : ℤ) = n - p₂ + q₂)
      (h₁ : ∀ k < L, word (P₁ + k) = word k ∧ word (P₁ + d₁ + k) = word k)
      (h₂ : ∀ k < L, word (P₂ + k) = word k ∧ word (P₂ + d₂ + k) = word k) :
      ∃ n, (∃ x ∈ U₁, sh n x ∈ V₁) ∧ ∃ y ∈ V₂, sh n y ∈ U₂ := by
    obtain ⟨x, hx⟩ := exists_pair h₁ (0 - M - p₁)
    obtain ⟨y, hy⟩ := exists_pair h₂ (0 - M - q₂)
    have h0 (ω : Shift) : sh 0 ω = ω := ext fun i ↦ by rw [coe_sh, add_zero]
    refine ⟨n, ⟨x, ?_, ?_⟩, y, ?_, ?_⟩
    · rw [← h0 x]
      exact mem_of_occurs hM₁ hp₁ (L := L) (by omega) fun k hk ↦ (hx k hk).1
    · refine mem_of_occurs hM₂ hq₁ (L := L) (by omega) fun k hk ↦ ?_
      rw [← (hx k hk).2, hd₁]; congr 1; ring
    · rw [← h0 y]
      exact mem_of_occurs hM₄ hq₂ (L := L) (by omega) fun k hk ↦ (hy k hk).1
    · refine mem_of_occurs hM₃ hp₂ (L := L) (by omega) fun k hk ↦ ?_
      rw [← (hy k hk).2, hd₂]; congr 1; ring
  rcases le_total (p₁ + p₂) (q₁ + q₂) with h | h
  · obtain ⟨p, r, p', hr⟩ := independent L (q₁ + q₂ - (p₁ + p₂))
    exact fin (r + q₁ - p₁) r (r + (q₁ + q₂ - (p₁ + p₂))) p p' (by omega) (by omega)
      (fun k hk ↦ ⟨(hr k hk).1, (hr k hk).2.1⟩) fun k hk ↦ ⟨(hr k hk).2.2.1, (hr k hk).2.2.2⟩
  · obtain ⟨p, r, p', hr⟩ := independent L (p₁ + p₂ - (q₁ + q₂))
    exact fin (r + p₂ - q₂) (r + (p₁ + p₂ - (q₁ + q₂))) r p' p (by omega) (by omega)
      (fun k hk ↦ ⟨(hr k hk).2.2.1, (hr k hk).2.2.2⟩) fun k hk ↦ ⟨(hr k hk).1, (hr k hk).2.1⟩

/-- All orbits visit each nonempty open set with bounded gaps. -/
private theorem visits (ω : Shift) {U : Set Shift} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ G : ℕ, ∀ i : ℤ, ∃ n, i ≤ n ∧ n ≤ i + G ∧ sh n ω ∈ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨M, hM⟩ := exists_window hU hx
  obtain ⟨p, hp⟩ := window x M
  obtain ⟨G, hG⟩ := occurs (p + (2 * M + 1))
  refine ⟨G, fun i ↦ ?_⟩
  obtain ⟨j, h1, h2, h3⟩ := hG ω (i - M - p)
  refine ⟨j + M + p, by omega, by omega, mem_of_occurs (hM M le_rfl) hp le_rfl fun k hk ↦ ?_⟩
  rw [← h3 k hk]; congr 1; ring

/-- The subshift as a minimal system. -/
public noncomputable def system : System Shift where
  s := sh
  continuous_s n := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    exact (continuous_apply (i + n)).comp continuous_coe
  s_zero ω := ext fun i ↦ by rw [coe_sh, add_zero]
  s_add m n ω := ext fun i ↦ by rw [coe_sh, coe_sh, coe_sh, add_assoc]
  forward ω U hU hne N := by
    obtain ⟨G, hG⟩ := visits ω hU hne
    obtain ⟨n, h1, -, h2⟩ := hG N
    exact ⟨n, h1, h2⟩
  backward ω U hU hne N := by
    obtain ⟨G, hG⟩ := visits ω hU hne
    obtain ⟨n, -, h1, h2⟩ := hG (N - G)
    exact ⟨n, by omega, h2⟩
  transitive U₁ V₁ U₂ V₂ h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ := by
    obtain ⟨n, hx, y, hy, hy'⟩ := transitive_aux h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈
    refine ⟨n, hx, _, hy', ?_⟩
    have : sh (-n) (sh n y) = y := ext fun i ↦ by rw [coe_sh, coe_sh, neg_add_cancel_right]
    rwa [this]

public instance : Nontrivial Shift := by
  obtain ⟨x, hx⟩ := exists_extension 0 1 0
  obtain ⟨y, hy⟩ := exists_extension 2 1 0
  refine ⟨x, y, fun h ↦ ?_⟩
  have h1 := hx 0 one_pos
  have h2 := hy 0 one_pos
  rw [h, h2] at h1
  rw [Nat.add_zero, Nat.add_zero, word_zero, word_two] at h1
  exact Bool.noConfusion h1

end TopologyByExample.OpenProblems.Resolved.RankOneShift
