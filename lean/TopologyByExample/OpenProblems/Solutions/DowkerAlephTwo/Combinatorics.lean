/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DowkerAlephTwo.Topology
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Pigeonhole

/-!
# Big closed sets in the walk topology

A set of points is *big* when its ordinal coordinates are unbounded in `ω₂` (for subsets of
`ω₂ × ℤ` this is the same as having cardinality `ℵ₂`, but only unboundedness is used).

* `exists_absorbing` (Carvalho–Rodrigues, Lemma 6.7): for countably many closed sets there are
  `γ` and an unbounded set `E'` of points of cofinality `ω₁` such that each of the closed sets
  contains `(η, j − ρ₂(ξ, η))` whenever it contains `(ξ, j)`, `γ ≤ ξ < η` and `η ∈ E'`.
* `exists_triple` (Lemma 6.8): in an unbounded set there are, above every bound, triples
  `α < β < γ` with `ρ₂(α, β) = ρ₂(α, γ)` and `ρ₂(β, γ)` equal to a fixed `d`.
* `not_forall_disjoint_family` (Lemma 6.9): there is a finite bound on the size of families of
  pairwise disjoint big closed sets.
* `exists_core` (Lemma 6.10): there is a big closed set `Y` with no two disjoint big closed
  subsets.
* `big_inter_z_lt` (a form of Lemma 6.13): every big closed set has big parts below every level.

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint, Lemmas 6.7–6.10 and 6.13 (read in full). The proofs follow
  the paper. Departures: "size `ℵ₂`" is replaced by "unbounded"; Lemma 6.7 returns an unbounded
  rather than a stationary set; the chain construction in Lemma 6.9 is an induction on the
  multiple `m` of `d`; Lemma 6.13 is proved only in the weaker form needed (no stationary set of
  levels).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Function

namespace TopologyByExample.DowkerAlephTwo

/-- A set of points is big when its ordinal coordinates are unbounded. -/
def Big (A : Set Pt) : Prop := ∀ θ : Omega2, ∃ p ∈ A, θ < p.o

theorem exists_subset_Le_of_not_big {A : Set Pt} (h : ¬ Big A) : ∃ β, A ⊆ Le β := by
  simp only [Big, not_forall, not_exists, not_and, not_lt] at h
  obtain ⟨β, hβ⟩ := h
  exact ⟨β, fun p hp ↦ hβ p hp⟩

theorem big_univ : Big (univ : Set Pt) := fun θ ↦ by
  obtain ⟨η, hη⟩ := exists_gt θ
  exact ⟨⟨η, 0⟩, mem_univ _, hη⟩

/-- **Absorption** (Carvalho–Rodrigues, Lemma 6.7). -/
theorem exists_absorbing {ι : Type} [Countable ι] (F : ι → Set Pt) (hF : ∀ i, IsClosed (F i)) :
    ∃ γ : Omega2, ∃ E' ⊆ E, (∀ θ, ∃ η ∈ E', θ < η) ∧
      ∀ i, ∀ η ∈ E', ∀ ξ, γ ≤ ξ → ξ < η → ∀ j : ℤ,
        (⟨ξ, j⟩ : Pt) ∈ F i → (⟨η, j - rho2 ξ η⟩ : Pt) ∈ F i := by
  classical
  have hc : ∀ η, η ∈ E → ∀ (i : ι) (k : ℤ), ∃ γ < η, (⟨η, k⟩ : Pt) ∉ F i →
      ∀ ξ, γ < ξ → ξ < η → (⟨ξ, k + rho2 ξ η⟩ : Pt) ∉ F i := by
    intro η hη i k
    by_cases hk : (⟨η, k⟩ : Pt) ∈ F i
    · obtain ⟨γ, hγ⟩ := exists_lt_of_mem_E hη
      exact ⟨γ, hγ, fun h ↦ absurd hk h⟩
    · obtain ⟨γ, hγ, h⟩ := IsClosed.exists_avoid (hF i) hk hη
      exact ⟨γ, hγ, fun _ ↦ h⟩
  choose c hclt hc using hc
  have hb : ∀ η (hη : η ∈ E), ∃ γ < η, ∀ i k, c η hη i k < γ := by
    intro η hη
    obtain ⟨γ, hγ, h⟩ := exists_bound_of_mem_E hη
      (countable_range fun q : ι × ℤ ↦ c η hη q.1 q.2)
      (by rintro _ ⟨q, rfl⟩; exact hclt η hη q.1 q.2)
    exact ⟨γ, hγ, fun i k ↦ h _ ⟨(i, k), rfl⟩⟩
  choose b hblt hb using hb
  let h : Omega2 → Omega2 := fun η ↦ if hη : η ∈ E then b η hη else η
  have hreg : ∀ x ∈ E, h x < x := fun x hx ↦ by
    simp only [h, hx, ↓reduceDIte]
    exact hblt x hx
  obtain ⟨a, ha⟩ := exists_cofinal_fiber hreg
  refine ⟨a, {η | η ∈ E ∧ h η = a}, fun η hη ↦ hη.1, fun θ ↦ ?_, ?_⟩
  · obtain ⟨η, hηE, hηa, hθη⟩ := ha θ
    exact ⟨η, ⟨hηE, hηa⟩, hθη⟩
  · rintro i η ⟨hηE, hηa⟩ ξ haξ hξη j hj
    by_contra hnot
    have hba : b η hηE = a := by
      simp only [h, hηE, ↓reduceDIte] at hηa
      exact hηa
    have := hc η hηE i (j - rho2 ξ η) hnot ξ
      (lt_of_lt_of_le (hb η hηE i _) (hba ▸ haξ)) hξη
    simp only [sub_add_cancel] at this
    exact this hj

/-- **The pigeonhole triple** (Carvalho–Rodrigues, Lemma 6.8). -/
theorem exists_triple {E' : Set Omega2} (hE' : ∀ θ, ∃ η ∈ E', θ < η) :
    ∃ d : ℕ, ∀ θ, ∃ α ∈ E', ∃ β ∈ E', ∃ γ ∈ E', θ < α ∧ α < β ∧ β < γ ∧
      rho2 α β = rho2 α γ ∧ rho2 β γ = d := by
  by_contra hcon
  push Not at hcon
  choose θ hθ using hcon
  obtain ⟨θs, hθs⟩ := exists_gt_of_countable (countable_range θ)
  obtain ⟨a, haE, ha⟩ := hE' θs
  let S : Set Omega2 := {y | y ∈ E' ∧ a < y}
  have hSunb : ∀ x, ∃ s ∈ S, x < s := fun x ↦ by
    obtain ⟨y, hyE, hy⟩ := hE' (max x a)
    exact ⟨y, ⟨hyE, lt_of_le_of_lt (le_max_right _ _) hy⟩,
      lt_of_le_of_lt (le_max_left _ _) hy⟩
  have hninj : ¬ Function.Injective (fun y : S ↦ rho2 a y.val) := fun hinj ↦
    not_countable_of_unbounded hSunb (Set.countable_coe_iff.mp hinj.countable)
  simp only [Function.Injective, not_forall] at hninj
  obtain ⟨y₁, y₂, hrho, hne⟩ := hninj
  have hne' : y₁.val ≠ y₂.val := fun h ↦ hne (Subtype.ext h)
  have key : ∀ u v : S, u.val < v.val → rho2 a u.val = rho2 a v.val → False := by
    intro u v huv hr
    exact hθ (rho2 u.val v.val) a haE u.val u.property.1 v.val v.property.1
      ((hθs _ ⟨_, rfl⟩).trans ha) u.property.2 huv hr rfl
  rcases lt_or_gt_of_ne hne' with h | h
  · exact key y₁ y₂ h hrho
  · exact key y₂ y₁ h hrho.symm

/-- **Finitely many disjoint big closed sets** (Carvalho–Rodrigues, Lemma 6.9): it is not the
case that for every `n` there are `n` pairwise disjoint big closed sets. -/
theorem not_forall_disjoint_family :
    ¬ ∀ n : ℕ, ∃ F : Fin n → Set Pt, (∀ i, IsClosed (F i)) ∧ (∀ i, Big (F i)) ∧
      Pairwise (Disjoint on F) := by
  intro hall
  choose Fam hcl hbig hdisj using hall
  obtain ⟨γ, E', -, hE'unb, habs⟩ :=
    exists_absorbing (fun q : Σ n, Fin n ↦ Fam q.1 q.2) (fun q ↦ hcl q.1 q.2)
  obtain ⟨d, hd⟩ := exists_triple hE'unb
  have hd1 : 1 ≤ d := by
    obtain ⟨_, _, β, _, γ', _, _, _, hβγ, _, hρ⟩ := hd γ
    rw [← hρ]
    exact one_le_rho2 hβγ
  let F := Fam (d + 1)
  have habsF : ∀ u, ∀ η ∈ E', ∀ ξ, γ ≤ ξ → ξ < η → ∀ j : ℤ,
      (⟨ξ, j⟩ : Pt) ∈ F u → (⟨η, j - rho2 ξ η⟩ : Pt) ∈ F u :=
    fun u ↦ habs ⟨d + 1, u⟩
  -- The chain argument: two of the sets cannot meet a level at heights differing by `m * d`.
  have key : ∀ u v, u ≠ v → ∀ m : ℕ, ∀ η ∈ E', γ ≤ η → ∀ h k : ℤ,
      (⟨η, h⟩ : Pt) ∈ F u → (⟨η, k⟩ : Pt) ∈ F v → h - k = m * d → False := by
    intro u v huv m
    induction m with
    | zero =>
      intro η _ _ h k hh hk hhk
      have : h = k := by simp at hhk; linarith
      subst this
      exact disjoint_left.mp (hdisj (d + 1) huv) hh hk
    | succ m IH =>
      intro η _ hγη h k hh hk hhk
      obtain ⟨α, hαE, β, hβE, γ', hγ'E, hηα, hαβ, hβγ', hρ, hρd⟩ := hd η
      have hγα : γ ≤ α := hγη.trans hηα.le
      have hγβ : γ ≤ β := hγα.trans hαβ.le
      have h1 := habsF u α hαE η hγη hηα h hh
      have h2 := habsF u β hβE α hγα hαβ _ h1
      have h3 := habsF u γ' hγ'E β hγβ hβγ' _ h2
      have k1 := habsF v α hαE η hγη hηα k hk
      have k2 := habsF v γ' hγ'E α hγα (hαβ.trans hβγ') _ k1
      refine IH γ' hγ'E (hγβ.trans hβγ'.le) _ _ h3 k2 ?_
      rw [hρ, hρd]
      push_cast at hhk ⊢
      linarith
  -- Choose a point of each set above `γ`, and push them to a common level `η₀`.
  have hpt : ∀ u, ∃ p ∈ F u, γ < p.o := fun u ↦ hbig (d + 1) u γ
  choose pt hptF hptγ using hpt
  obtain ⟨b, hb⟩ := exists_gt_of_countable (Set.finite_range fun u ↦ (pt u).o).countable
  obtain ⟨η₀, hη₀E, hbη₀⟩ := hE'unb b
  have hlt : ∀ u, (pt u).o < η₀ := fun u ↦ (hb _ ⟨u, rfl⟩).trans hbη₀
  let x : Fin (d + 1) → ℤ := fun u ↦ (pt u).z - rho2 (pt u).o η₀
  have hx : ∀ u, (⟨η₀, x u⟩ : Pt) ∈ F u := fun u ↦
    habsF u η₀ hη₀E (pt u).o (hptγ u).le (hlt u) (pt u).z (by simpa using hptF u)
  have hγη₀ : γ ≤ η₀ := ((hptγ 0).trans (hlt 0)).le
  -- Pigeonhole modulo `d`.
  have hdpos : (0 : ℤ) < d := by exact_mod_cast hd1
  let r : Fin (d + 1) → Fin d := fun u ↦
    ⟨(x u % (d : ℤ)).toNat, by
      have h0 := Int.emod_nonneg (x u) hdpos.ne'
      have h1 := Int.emod_lt_of_pos (x u) hdpos
      omega⟩
  obtain ⟨u, v, huv, hr⟩ := Fintype.exists_ne_map_eq_of_card_lt r (by simp)
  have hmod : x u % (d : ℤ) = x v % (d : ℤ) := by
    have h0 := Int.emod_nonneg (x u) hdpos.ne'
    have h0' := Int.emod_nonneg (x v) hdpos.ne'
    have := congrArg Fin.val hr
    simp only [r] at this
    omega
  obtain ⟨m, hm⟩ : (d : ℤ) ∣ x u - x v :=
    Int.dvd_of_emod_eq_zero (by rw [Int.sub_emod, hmod, sub_self, Int.zero_emod])
  rcases le_or_gt 0 m with hm0 | hm0
  · exact key u v huv m.toNat η₀ hη₀E hγη₀ (x u) (x v) (hx u) (hx v)
      (by rw [hm, Int.toNat_of_nonneg hm0]; ring)
  · exact key v u huv.symm (-m).toNat η₀ hη₀E hγη₀ (x v) (x u) (hx v) (hx u)
      (by rw [Int.toNat_of_nonneg (by omega)]; linarith)

/-- **A core** (Carvalho–Rodrigues, Lemma 6.10): a big closed set with no two disjoint big closed
subsets. -/
theorem exists_core : ∃ Y : Set Pt, IsClosed Y ∧ Big Y ∧
    ∀ H K : Set Pt, IsClosed H → IsClosed K → H ⊆ Y → K ⊆ Y → Disjoint H K →
      Big H → Big K → False := by
  classical
  let P : ℕ → Prop := fun n ↦ ∃ F : Fin n → Set Pt, (∀ i, IsClosed (F i)) ∧
    (∀ i, Big (F i)) ∧ Pairwise (Disjoint on F)
  have hex : ∃ m, ¬ P m := by
    by_contra h
    push Not at h
    exact not_forall_disjoint_family h
  have hP0 : P 0 := ⟨Fin.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩
  have hP1 : P 1 := ⟨fun _ ↦ univ, fun _ ↦ isClosed_univ, fun _ ↦ big_univ,
    fun i j hij ↦ absurd (Subsingleton.elim i j) hij⟩
  obtain ⟨m, hm, hmin⟩ : ∃ m, ¬ P m ∧ ∀ k < m, P k :=
    ⟨Nat.find hex, Nat.find_spec hex, fun k hk ↦ not_not.mp (Nat.find_min hex hk)⟩
  have hm2 : 2 ≤ m := by
    by_contra hlt
    rcases (show m = 0 ∨ m = 1 by omega) with h0 | h1
    · exact hm (h0 ▸ hP0)
    · exact hm (h1 ▸ hP1)
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
  have hPn : P n := hmin n (by omega)
  obtain ⟨F, hFc, hFb, hFd⟩ := hPn
  have hn : 0 < n := by omega
  let i₀ : Fin n := ⟨0, hn⟩
  refine ⟨F i₀, hFc i₀, hFb i₀, fun H K hH hK hHY hKY hHK hHb hKb ↦ hm ?_⟩
  let F' : Fin n → Set Pt := fun j ↦ if j = i₀ then K else F j
  have hF'sub : ∀ j, F' j ⊆ F j := fun j ↦ by
    by_cases hj : j = i₀
    · simp only [F', hj, ↓reduceIte]
      exact hKY
    · simp only [F', hj, ↓reduceIte]
      exact subset_rfl
  have hHF' : ∀ j, Disjoint H (F' j) := fun j ↦ by
    by_cases hj : j = i₀
    · simp only [F', hj, ↓reduceIte]
      exact hHK
    · exact ((hFd (Ne.symm hj)).mono_left hHY).mono_right (hF'sub j)
  refine ⟨Fin.cons H F', ?_, ?_, ?_⟩
  · intro i
    refine Fin.cases hH (fun j ↦ ?_) i
    simp only [Fin.cons_succ, F']
    split_ifs
    · exact hK
    · exact hFc j
  · intro i
    refine Fin.cases hHb (fun j ↦ ?_) i
    simp only [Fin.cons_succ, F']
    split_ifs
    · exact hKb
    · exact hFb j
  · intro a c hac
    induction a using Fin.cases with
    | zero =>
      induction c using Fin.cases with
      | zero => exact absurd rfl hac
      | succ j => simpa [Function.onFun] using hHF' j
    | succ i =>
      induction c using Fin.cases with
      | zero => simpa [Function.onFun] using (hHF' i).symm
      | succ j =>
        have hij : i ≠ j := fun h ↦ hac (by rw [h])
        simp only [Function.onFun, Fin.cons_succ]
        exact ((hFd hij).mono_left (hF'sub i)).mono_right (hF'sub j)

/-- **Low points** (a form of Carvalho–Rodrigues, Lemma 6.13): a big closed set has big parts
below every level. -/
theorem big_inter_z_lt {Y : Set Pt} (hY : IsClosed Y) (hbig : Big Y) (n : ℤ) :
    Big (Y ∩ {p | p.z < n}) := by
  obtain ⟨γ, E', -, hE'unb, habs⟩ := exists_absorbing (fun _ : Unit ↦ Y) (fun _ ↦ hY)
  obtain ⟨p₀, hp₀Y, hp₀γ⟩ := hbig γ
  have step : ∀ p ∈ Y, γ ≤ p.o → ∀ θ, ∃ q ∈ Y, γ ≤ q.o ∧ θ < q.o ∧ q.z + 1 ≤ p.z := by
    intro p hpY hγp θ
    obtain ⟨η, hηE, hη⟩ := hE'unb (max p.o θ)
    have hpη : p.o < η := lt_of_le_of_lt (le_max_left _ _) hη
    refine ⟨⟨η, p.z - rho2 p.o η⟩, habs () η hηE p.o hγp hpη p.z (by simpa using hpY),
      hγp.trans hpη.le, lt_of_le_of_lt (le_max_right _ _) hη, ?_⟩
    have := one_le_rho2 hpη
    change p.z - (rho2 p.o η : ℤ) + 1 ≤ p.z
    omega
  have claim : ∀ r : ℕ, ∀ θ, ∃ q ∈ Y, γ ≤ q.o ∧ θ < q.o ∧ q.z + r ≤ p₀.z := by
    intro r
    induction r with
    | zero =>
      intro θ
      obtain ⟨q, hqY, hγq, hθq, hq⟩ := step p₀ hp₀Y hp₀γ.le θ
      exact ⟨q, hqY, hγq, hθq, by push_cast; omega⟩
    | succ r IH =>
      intro θ
      obtain ⟨q, hqY, hγq, _, hq⟩ := IH θ
      obtain ⟨q', hq'Y, hγq', hθq', hq'⟩ := step q hqY hγq θ
      exact ⟨q', hq'Y, hγq', hθq', by push_cast; omega⟩
  intro θ
  obtain ⟨q, hqY, -, hθq, hq⟩ := claim (p₀.z - n + 1).toNat θ
  refine ⟨q, ⟨hqY, ?_⟩, hθq⟩
  change q.z < n
  omega

end TopologyByExample.DowkerAlephTwo
