/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Submodel
public import Mathlib.Order.Lattice.Nat

/-!
# Intervals in big families

An interval is a window for a big family if it contains finitely many members of the family which
handle all colourings with a given number of colours. A decreasing sequence of conditions with
one stem has a diagonal lower bound: its parts above the nodes far from the stem are below the
later members of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {p q r : Pre} {o s t : Finset ℕ}

/-- Sequences of natural numbers can be chosen inside the model, by taking least values. -/
theorem exists_natSeq {R : ℕ → ℕ → ℕ → Prop}
    (hR : DefinablePred V (fun ρ ↦ R (de ℕ (ρ 0)) (de ℕ (ρ 1)) (de ℕ (ρ 2)))) (a : ℕ)
    (h : ∀ n x, ∃ y, R n x y) :
    ∃ f : ℕ → ℕ, f 0 = a ∧ (∀ n, R n (f n) (f (n + 1))) ∧ Term V (fun ρ ↦ f (de ℕ (ρ 0))) := by
  refine ⟨Nat.rec (motive := fun _ ↦ ℕ) a (fun n x ↦ sInf {y | R n x y}), rfl,
    fun n ↦ Nat.sInf_mem (s := {y | R n _ y}) (h n _), ?_⟩
  refine Term.natRec (b := fun _ ↦ a) (s := fun n x _ ↦ sInf {y | R n x y}) (.const a) ?_
    (.ofDef (.var 0))
  have h1 : DefinablePred V (fun ρ ↦ R (de ℕ (ρ 1)) (de ℕ (ρ 2)) (de ℕ (ρ 0))) :=
    (hR.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have h2 : DefinablePred V (fun ρ ↦ R (de ℕ (ρ 2)) (de ℕ (ρ 3)) (de ℕ (ρ 0))) :=
    (hR.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have h3 : DefinablePred V (fun ρ ↦ R (de ℕ (ρ 1)) (de ℕ (ρ 2)) (de ℕ (ρ 0)) ∧
      ∀ y, R (de ℕ (ρ 1)) (de ℕ (ρ 2)) y → de ℕ (ρ 0) ≤ y) := by rdef [h1, h2]
  have hm (n x : ℕ) : sInf {y | R n x y} ∈ {y | R n x y} := Nat.sInf_mem (h n x)
  refine h3.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ?_, fun he ↦ ?_⟩
  · exact le_antisymm (h2 _ (hm _ _)) (Nat.sInf_le h1)
  · change de ℕ (ρ 0) = sInf _ at he
    rw [he]
    exact ⟨hm _ _, fun y hy ↦ Nat.sInf_le hy⟩

/-- A definable sequence of numbers can be evaluated at a definable number. -/
theorem Term.at {f : ℕ → ℕ} (h : Term V (fun ρ ↦ f (de ℕ (ρ 0)))) {t : (ℕ → ZFSet.{u}) → ℕ}
    (ht : Term V t) : Term V (fun ρ ↦ f (t ρ)) :=
  .app1 (h.reindex (fun | 0 => 0 | _ => 1) |>.of_iff fun _ _ ↦ Iff.rfl) ht

/-- The interval from `u` to `v` contains finitely many members of `Z` which handle all
colourings given by `k` sets. -/
def Window (Z : Set (Finset ℕ)) (k u v : ℕ) : Prop :=
  ∃ F : Finset ℕ, Good k u F ∧ ∀ c ∈ F, fs c ∈ Z ∧ ∀ a ∈ fs c, a < v

/-- Being a window is definable. -/
theorem STerm.window {Z : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (hZ : STerm V Z)
    {k u v : (ℕ → ZFSet.{u}) → ℕ} (hk : Term V k) (hu : Term V u) (hv : Term V v) :
    DefinablePred V (fun ρ ↦ Window (Z ρ) (k ρ) (u ρ) (v ρ)) := by
  unfold Window Good
  rdef [hZ, hk, hu, hv, Term.natPair]

/-- All sufficiently long intervals with a given beginning are windows. -/
theorem Big.exists_window {Z : Set (Finset ℕ)} (h : Big Z) (k u : ℕ) :
    ∃ v, ∀ v' ≥ v, Window Z k u v' := by
  obtain ⟨F, hF, hFZ⟩ := big_iff.mp h k u
  obtain ⟨v, hv⟩ := exists_bound (F.biUnion fs)
  exact ⟨v, fun v' h ↦ ⟨F, hF, fun c hc ↦ ⟨hFZ c hc, fun a ha ↦
    (hv a (Finset.mem_biUnion.mpr ⟨c, hc, ha⟩)).trans_le h⟩⟩⟩

/-- A family containing all members of big families in suitable windows is big. -/
theorem big_of_windows {Z : Set (Finset ℕ)} (h : ∀ k m, ∃ Y j u v, k ≤ j ∧ m ≤ u ∧
    Window Y j u v ∧ ∀ z ∈ Y, (∀ a ∈ z, u ≤ a ∧ a < v) → z ∈ Z) : Big Z := by
  classical
  refine big_iff.mpr fun k m ↦ ?_
  obtain ⟨Y, j, u, v, hkj, hmu, ⟨F, hF, hFY⟩, hYZ⟩ := h k m
  refine ⟨F.filter fun c ↦ ∀ a ∈ fs c, u ≤ a, fun w ↦ ?_, fun c hc ↦ ?_⟩
  · obtain ⟨c, hc, h0, h1, h2⟩ := hF w
    exact ⟨c, Finset.mem_filter.mpr ⟨hc, h1⟩, h0, fun a ha ↦ hmu.trans (h1 a ha),
      fun i hi ↦ h2 i (hi.trans_le hkj)⟩
  · obtain ⟨hc, hu⟩ := Finset.mem_filter.mp hc
    exact hYZ _ (hFY c hc).1 fun a ha ↦ ⟨hu a ha, (hFY c hc).2 a ha⟩

/-- **Diagonal lower bounds.** A decreasing sequence of conditions with one stem has a lower bound
in the following sense: the parts above nodes far from the stem are below later members. -/
theorem exists_diagonal {P : ℕ → Pre} (hP : PTerm V (fun ρ ↦ P (de ℕ (ρ 0))))
    (hPo : ∀ n, Cond (P n) o) (hle : ∀ n, Below' (P (n + 1)) (P n)) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q (P 0) ∧
      ∀ m, ∃ k, ∀ t ∈ q.S, t ≠ o → (∀ a ∈ t, a ∉ o → k ≤ a) → Below' (above t q) (P m) := by
  have hmono {m n : ℕ} (h : m ≤ n) : Below' (P n) (P m) := by
    induction n, h using Nat.le_induction with
    | base => exact .refl _
    | succ n _ ih => exact (hle n).trans ih
  obtain ⟨b, hb⟩ := exists_bound o
  obtain ⟨n, hn0, hn, hnt⟩ := exists_natSeq (V := V)
    (R := fun i u v ↦ u < v ∧ Window (P i).Z i u v) (by
      pdef [STerm.window, PTerm.at hP]) b fun i u ↦ by
    obtain ⟨v, hv⟩ := (hPo i).big.exists_window i u
    exact ⟨max v (u + 1), by omega, hv _ (le_max_left _ _)⟩
  have hnm : StrictMono n := strictMono_nat_of_lt_succ fun i ↦ (hn i).1
  let q : Pre := ⟨{z | ∃ i, z ∈ (P i).Z ∧ ∀ a ∈ z, n i ≤ a ∧ a < n (i + 1)},
    {s | s = o ∨ ∃ i, s ∈ (P i).S ∧ (∃ b ∈ s, b ∉ o ∧ b < n (i + 1)) ∧
      ∀ b ∈ s, b ∉ o → n i ≤ b}⟩
  have hidx {i j a : ℕ} (h1 : n i ≤ a) (h2 : a < n (j + 1)) : i ≤ j :=
    Nat.lt_succ_iff.mp (hnm.lt_iff_lt.mp (h1.trans_lt h2))
  have hob {z : Finset ℕ} {i : ℕ} (hz : ∀ a ∈ z, n i ≤ a) : ∀ a ∈ z, a ∉ o := fun a ha hao ↦ by
    have h1 := hb a hao
    have h2 := hnm.monotone (Nat.zero_le i)
    have h3 := hz a ha
    omega
  have hc : Cond q o := by
    refine ⟨big_of_windows fun k m ↦ ?_, .inl rfl, ?_, ?_⟩
    · refine ⟨_, max k m, _, _, le_max_left _ _, (le_max_right k m).trans (hnm.le_apply),
        (hn _).2, fun z hz h ↦ ⟨_, hz, h⟩⟩
    · rintro s (rfl | ⟨i, hs, -⟩)
      exacts [.refl _, (hPo i).ext s hs]
    · rintro s hs z ⟨j, hz, hzj⟩ hsz
      rcases hs with rfl | ⟨i, hs, ⟨b, hbs, hbo, hbi⟩, hsi⟩
      · obtain ⟨x, hx, ⟨a, ha⟩, hS⟩ := (hPo j).step s (hPo j).stem z hz hsz
        refine ⟨x, hx, ⟨a, ha⟩, .inr ⟨j, hS, ⟨a, Finset.mem_union_right _ ha,
          hob (fun a ha ↦ (hzj a ha).1) a (hx ha), (hzj a (hx ha)).2⟩, fun c hc hco ↦ ?_⟩⟩
        exact (hzj c (hx ((Finset.mem_union.mp hc).resolve_left hco))).1
      · obtain ⟨a, ha⟩ := (hPo j).nonempty z hz
        have hij : i ≤ j := hidx ((hsi b hbs hbo).trans (hsz b hbs a ha).le) (hzj a ha).2
        obtain ⟨y, hy, hyz⟩ := (hmono hij).refine z hz
        obtain ⟨x, hx, h0, hS⟩ := (hPo i).step s hs y hy (hsz.mono hyz)
        refine ⟨x, hx.trans hyz, h0, .inr ⟨i, hS, ⟨b, Finset.mem_union_left _ hbs, hbo, hbi⟩,
          fun c hc hco ↦ ?_⟩⟩
        rcases Finset.mem_union.mp hc with hc | hc
        · exact hsi c hc hco
        · exact (hsi b hbs hbo).trans (hsz b hbs c (hyz (hx hc))).le
  refine ⟨q, ?_, hc, ⟨fun z ⟨i, hz, _⟩ ↦ (hmono (Nat.zero_le i)).refine z hz, ?_⟩, fun m ↦
    ⟨n m, fun t ht hto htm ↦ ⟨?_, ?_⟩⟩⟩
  · refine PTerm.real (P := fun _ ↦ q) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    pdef [PTerm.at hP, Term.at hnt]
  · rintro s (rfl | ⟨i, hs, -⟩)
    exacts [(hPo 0).stem, (hmono (Nat.zero_le i)).sub hs]
  · rintro z ⟨⟨j, hz, hzj⟩, htz⟩
    obtain ⟨i, hs, ⟨b, hbs, hbo, hbi⟩, hsi⟩ := ht.resolve_left hto
    obtain ⟨a, ha⟩ := (hPo j).nonempty z hz
    exact (hmono (hidx ((htm b hbs hbo).trans (htz b hbs a ha).le) (hzj a ha).2)).refine z hz
  · rintro s ⟨hs, hts⟩
    obtain ⟨i, -, ⟨b, hbt, hbo, -⟩, -⟩ := ht.resolve_left hto
    obtain ⟨j, hs, ⟨c, hcs, hco, hcj⟩, hsj⟩ := hs.resolve_left fun h ↦ hbo (h ▸ hts.1 hbt)
    refine (hmono (?_ : m ≤ j)).sub hs
    by_cases hct : c ∈ t
    · exact hidx (htm c hct hco) hcj
    · exact hidx ((htm b hbt hbo).trans (hts.2 c hcs hct b hbt).le) hcj

end TopologyByExample.Forcing.FilterMiller
