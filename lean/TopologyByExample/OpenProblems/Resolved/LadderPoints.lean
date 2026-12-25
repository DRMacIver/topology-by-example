/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Spaces.TinyBundle012

/-!
# Ultrafilters following a guessing ladder system

Given a ladder system on the countable limit ordinals, there are distinct nonprincipal ultrafilters
`x a` on the natural numbers, one for each countable ordinal `a`, such that for each limit `d ≤ a`
the point `x a` lies in the closure of the points placed on the ladder of `d`. The recursion never
stops, because an infinite closed subset of `βℕ` has `2 ^ 𝔠` points. By compactness there is also a
nonprincipal ultrafilter in the closure of the points of every ladder.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order Filter Cardinal
open TopologyByExample.OrdinalCombinatorics TopologyByExample.NovakAccumulation

namespace TopologyByExample.OpenProblems.Resolved.LadderPoints

/-- A recursion in which each value is subject to a condition on the earlier values. -/
theorem exists_recursive {I U : Type*} [LinearOrder I] [WellFoundedLT I] [Nonempty U]
    (P : (I → U) → I → U → Prop)
    (hloc : ∀ x y a u, (∀ b < a, x b = y b) → P x a u → P y a u)
    (hex : ∀ x a, (∀ b < a, P x b (x b)) → ∃ u, P x a u) : ∃ x, ∀ a, P x a (x a) := by
  classical
  obtain ⟨u0⟩ := ‹Nonempty U›
  let ext (a : I) (old : ∀ b, b < a → U) : I → U := fun b ↦ if h : b < a then old b h else u0
  let step (a : I) (old : ∀ b, b < a → U) : U :=
    if h : ∃ u, P (ext a old) a u then h.choose else u0
  let x : I → U := wellFounded_lt.fix step
  have hx (a : I) : x a = step a fun b _ ↦ x b := WellFounded.fix_eq _ _ _
  refine ⟨x, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have he (b : I) (hb : b < a) : x b = ext a (fun b _ ↦ x b) b := by simp [ext, hb]
    obtain ⟨u, hu⟩ := hex x a ih
    have h : ∃ u, P (ext a fun b _ ↦ x b) a u := ⟨u, hloc _ _ a u he hu⟩
    have hs : x a = h.choose := by rw [hx]; exact dite_eq_left h
    rw [hs]
    exact hloc _ _ a _ (fun b hb ↦ (he b hb).symm) h.choose_spec

/-- The ultrafilters containing the set of even numbers. -/
@[expose] def evens : Set (Ultrafilter ℕ) := {u | {n : ℕ | n % 2 = 0} ∈ u}

theorem isClosed_evens : IsClosed evens := ultrafilter_isClosed_basic _

theorem infinite_evens : evens.Infinite :=
  infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (pure (2 * n) : Ultrafilter ℕ))
    (fun a b h ↦ by have := Ultrafilter.pure_injective h; omega)
    (fun n ↦ show {n : ℕ | n % 2 = 0} ∈ (pure (2 * n) : Ultrafilter ℕ) from
      Ultrafilter.mem_pure.2 (by simp))

/-- An infinite closed set of ultrafilters has a point outside any countable set. -/
theorem exists_mem_notMem {S C : Set (Ultrafilter ℕ)} (hS : IsClosed S) (hi : S.Infinite)
    (hC : C.Countable) : (S \ C).Infinite := by
  intro hf
  have h : S.Countable := (hf.countable.union hC).mono fun x hx ↦ by
    by_cases h : x ∈ C
    · exact Or.inr h
    · exact Or.inl ⟨hx, h⟩
  have h1 := NovakDisjointSupports.cardinal_infinite_closed hS hi
  exact ((le_aleph0_iff_set_countable.2 h).trans_lt aleph0_lt_kappa).ne h1

/-- The countable ordinals. -/
abbrev Stage : Type := OrdinalCombinatorics.OmegaOne

variable (L : GuessingLadderSystem)

/-- The conditions on the point placed at a stage. -/
@[expose] def Good (x : Stage → Ultrafilter ℕ) (a : Stage) (u : Ultrafilter ℕ) : Prop :=
  u ∈ evens ∧ u ∉ principals ∧ (∀ b < a, u ≠ x b) ∧
    ∀ d : LimitStage, d.val ≤ a → u ∈ closure (range fun n ↦ x ((L.ladder d).point n))

/-- The closed set of candidates at a stage. -/
private def cand (x : Stage → Ultrafilter ℕ)
    (a : Stage) : Set (Ultrafilter ℕ) :=
  evens ∩ ⋂ d : LimitStage, ⋂ _ : d.val ≤ a, closure (range fun n ↦ x ((L.ladder d).point n))

private theorem isClosed_cand (x : Stage → Ultrafilter ℕ) (a : Stage) :
    IsClosed (cand L x a) :=
  isClosed_evens.inter (isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure)

private theorem infinite_cand (x : Stage → Ultrafilter ℕ) (a : Stage)
    (h : ∀ b < a, Good L x b (x b)) : (cand L x a).Infinite := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases ha : IsSuccLimit a
    · let d0 : LimitStage := ⟨a, ha⟩
      let s : ℕ → Ultrafilter ℕ := fun n ↦ x ((L.ladder d0).point n)
      have hs (n : ℕ) : Good L x _ (s n) := h _ ((L.ladder d0).below n)
      have hinj : Function.Injective s := by
        intro m n hmn
        rcases lt_trichotomy m n with hl | hl | hl
        · exact ((hs n).2.2.1 _ ((L.ladder d0).strictMono hl) hmn.symm).elim
        · exact hl
        · exact ((hs m).2.2.1 _ ((L.ladder d0).strictMono hl) hmn).elim
      have hinf := exists_mem_notMem (isClosed_closure (s := range s))
        ((infinite_range_of_injective hinj).mono subset_closure) (countable_range s)
      refine hinf.mono fun u hu ↦ ⟨?_, ?_⟩
      · exact closure_minimal (range_subset_iff.2 fun n ↦ (hs n).1) isClosed_evens hu.1
      · refine mem_iInter₂.2 fun d hd ↦ ?_
        rcases hd.lt_or_eq with hlt | heq
        · obtain ⟨n, hn⟩ := (L.ladder d0).cofinal d.val hlt
          have hsub : range s ⊆ s '' Iio n ∪ s '' Ici n := by
            rintro _ ⟨m, rfl⟩
            rcases lt_or_ge m n with hm | hm
            · exact Or.inl ⟨m, hm, rfl⟩
            · exact Or.inr ⟨m, hm, rfl⟩
          have h1 := closure_mono hsub hu.1
          rw [closure_union, ((finite_Iio n).image s).isClosed.closure_eq] at h1
          rcases h1 with h1 | h1
          · exact (hu.2 (image_subset_range _ _ h1)).elim
          · refine closure_minimal ?_ isClosed_closure h1
            rintro _ ⟨m, hm, rfl⟩
            exact (hs m).2.2.2 d (hn.le.trans ((L.ladder d0).strictMono.monotone hm))
        · obtain rfl : d = d0 := Subtype.ext heq
          exact hu.1
    · by_cases hm : IsMin a
      · refine infinite_evens.mono fun u hu ↦ ⟨hu, mem_iInter₂.2 fun d hd ↦ ?_⟩
        exact (d.property.not_isMin (hm.mono hd)).elim
      · have : ∃ b, b ⋖ a := by
          by_contra hc
          exact ha ⟨hm, fun b hb ↦ hc ⟨b, hb⟩⟩
        obtain ⟨b, hb⟩ := this
        have hi := ih b hb.lt fun c hc ↦ h c (hc.trans hb.lt)
        refine hi.mono fun u (hu : u ∈ cand L x b) ↦ ⟨hu.1, ?_⟩
        refine mem_iInter₂.2 fun d hd ↦ mem_iInter₂.1 hu.2 d ?_
        have hne : d.val ≠ a := fun he ↦ ha (he ▸ d.property)
        exact not_lt.1 fun hbd ↦ hb.2 hbd (hd.lt_of_ne hne)

/-- Points placed along all countable ordinals, each in the closure of all earlier ladders. -/
theorem exists_points : ∃ x : Stage → Ultrafilter ℕ, ∀ a, Good L x a (x a) := by
  refine exists_recursive (Good L) (fun x y a u hxy hu ↦ ⟨hu.1, hu.2.1, fun b hb ↦ ?_,
    fun d hd ↦ ?_⟩) fun x a h ↦ ?_
  · rw [← hxy b hb]
    exact hu.2.2.1 b hb
  · have he : (fun n ↦ x ((L.ladder d).point n)) = fun n ↦ y ((L.ladder d).point n) :=
      funext fun n ↦ hxy _ (((L.ladder d).below n).trans_le hd)
    rw [← he]
    exact hu.2.2.2 d hd
  · obtain ⟨u, hu, hn⟩ := (exists_mem_notMem (isClosed_cand L x a) (infinite_cand L x a h)
      (principals_countable.union ((to_countable (Iio a)).image x))).nonempty
    exact ⟨u, hu.1, fun hp ↦ hn (Or.inl hp), fun b hb he ↦ hn (Or.inr ⟨b, hb, he.symm⟩),
      fun d hd ↦ mem_iInter₂.1 hu.2 d hd⟩

/-- A nonprincipal ultrafilter in the closure of the points of every ladder. -/
theorem exists_limit {x : Stage → Ultrafilter ℕ} (hx : ∀ a, Good L x a (x a)) :
    ∃ p ∈ evens, p ∉ principals ∧
      ∀ d : LimitStage, p ∈ closure (range fun n ↦ x ((L.ladder d).point n)) := by
  obtain ⟨b0, -⟩ := exists_bound_of_countable (countable_empty (α := Stage))
  have : Nonempty Stage := ⟨b0⟩
  obtain ⟨p, hp⟩ := exists_clusterPt_of_compactSpace (map x atTop)
  have hcl (a : Stage) : p ∈ closure (x '' Ici a) :=
    hp.mem_closure_of_mem _ (image_mem_map (mem_atTop a))
  refine ⟨p, ?_, ?_, fun d ↦ ?_⟩
  · refine closure_minimal ?_ isClosed_evens (hcl b0)
    rintro _ ⟨a, -, rfl⟩
    exact (hx a).1
  · rintro ⟨n, rfl⟩
    obtain ⟨_, hu, a, -, rfl⟩ := mem_closure_iff.1 (hcl b0) _
      (ultrafilter_isOpen_basic {n}) (show {n} ∈ (pure n : Ultrafilter ℕ) from
        Ultrafilter.mem_pure.2 rfl)
    refine (hx a).2.1 ⟨n, ?_⟩
    exact Ultrafilter.eq_of_le ((le_pure_iff.2 hu : (x a : Filter ℕ) ≤ pure n)) |>.symm
  · refine closure_minimal ?_ isClosed_closure (hcl d.val)
    rintro _ ⟨a, ha, rfl⟩
    exact (hx a).2.2.2 d ha

end TopologyByExample.OpenProblems.Resolved.LadderPoints
