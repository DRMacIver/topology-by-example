/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.22: a fixed ultrafilter image forces a set of fixed points

Item 11.22 says that for an ultrafilter `U` on `ω` and a function `f : ω → ω`, if the image `f(U)` equals `U`, then the
set of natural numbers `n` with `f n = n` belongs to `U`. The book's ultrafilter is an `Ultrafilter ℕ`, its
function is a function `ℕ → ℕ`, and its image `f(U)` is the glossary's `imageUltrafilter f U`, which is
`Ultrafilter.map f U` and is bridged to the book's formula by `mem_imageUltrafilter_iff`. The equality `f(U) = U`
is an equality of ultrafilters, that is, of the families of their members.

The proof follows the book's three-way split of `ℕ` into the points where `f` decreases, fixes or increases the
index. The fixed points are the complement of the other two pieces, so it suffices to show that neither the
decreasing set nor the increasing set belongs to `U`. Both are handled by one principle: a set `P` in `U` with
`f n ∉ P` for every `n ∈ P` cannot exist, because `f⁻¹ P` then also lies in `U`. A piece is split into two
classes, by the parity of the time its orbit takes to leave the piece or, for the forever-increasing orbits, by the
parity of the path joining each orbit to a base point, and each class has the forbidden property.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- If `f(U) = U`, then the preimage under `f` of every member of `U` is a member of `U`. -/
private lemma preimage_mem_of_image_eq {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U) :
    ∀ A ∈ U, f ⁻¹' A ∈ U := by
  intro A hA
  have hAi : A ∈ imageUltrafilter f U := by
    rw [hf]
    exact hA
  obtain ⟨y, hy, hyA⟩ := (mem_imageUltrafilter_iff f U A).mp hAi
  exact Filter.mem_of_superset hy (fun n hn => hyA ⟨n, hn, rfl⟩)

/-- Every member of `U` contains a point whose image is again in it. -/
private lemma exists_self_map {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U)
    {A : Set ℕ} (hA : A ∈ U) : ∃ n ∈ A, f n ∈ A := by
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hA (hU A hA))
  exact ⟨n, hn.1, hn.2⟩

/-- A set whose points are all mapped out of it does not belong to `U`. -/
private lemma not_mem_of_self_avoiding {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U)
    {P : Set ℕ} (hP : ∀ n ∈ P, f n ∉ P) : P ∉ U := by
  intro hPU
  obtain ⟨n, hn, hfn⟩ := exists_self_map hU hPU
  exact hP n hn hfn

/-- A union of two self-avoiding sets does not belong to `U`, since `U` contains one of the two pieces. -/
private lemma not_mem_of_union_self_avoiding {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U)
    {A B : Set ℕ} (hA : ∀ n ∈ A, f n ∉ A) (hB : ∀ n ∈ B, f n ∉ B) : A ∪ B ∉ U := by
  intro h
  rcases Ultrafilter.union_mem_iff.mp h with h' | h'
  · exact not_mem_of_self_avoiding hU hA h'
  · exact not_mem_of_self_avoiding hU hB h'

/-- The first time the orbit of `n` under `f` leaves `S`, as a natural number (meaningful when it leaves). -/
private noncomputable def exitTime (f : ℕ → ℕ) (S : Set ℕ) (n : ℕ) : ℕ :=
  sInf {k | f^[k] n ∉ S}

private lemma exitTime_mem {f : ℕ → ℕ} {S : Set ℕ} {n : ℕ} (h : ∃ k, f^[k] n ∉ S) :
    f^[exitTime f S n] n ∉ S :=
  Nat.sInf_mem (s := {k | f^[k] n ∉ S}) h

private lemma exitTime_le {f : ℕ → ℕ} {S : Set ℕ} {n k : ℕ} (h : f^[k] n ∉ S) :
    exitTime f S n ≤ k :=
  Nat.sInf_le (s := {k | f^[k] n ∉ S}) h

/-- Along an orbit that starts in `S` and leaves it, the exit time of the image is one less than that of the point. -/
private lemma exitTime_succ {f : ℕ → ℕ} {S : Set ℕ} {n : ℕ} (hnS : n ∈ S) (hex : ∃ k, f^[k] n ∉ S) :
    exitTime f S (f n) + 1 = exitTime f S n := by
  have hmem : f^[exitTime f S n] n ∉ S := exitTime_mem hex
  have hpos : 0 < exitTime f S n := by
    rcases Nat.eq_zero_or_pos (exitTime f S n) with h0 | h0
    · rw [h0, Function.iterate_zero_apply] at hmem
      exact absurd hnS hmem
    · exact h0
  obtain ⟨j, hj⟩ : ∃ j, exitTime f S n = j + 1 := ⟨exitTime f S n - 1, by omega⟩
  have hstep : f^[j + 1] n = f^[j] (f n) := Function.iterate_succ_apply f j n
  have hjex : f^[j] (f n) ∉ S := by
    rw [← hstep, ← hj]
    exact hmem
  have h1 : exitTime f S (f n) ≤ j := exitTime_le hjex
  have hfex : ∃ k, f^[k] (f n) ∉ S := ⟨j, hjex⟩
  have hstep2 : f^[exitTime f S (f n) + 1] n = f^[exitTime f S (f n)] (f n) :=
    Function.iterate_succ_apply f _ n
  have h2 : exitTime f S n ≤ exitTime f S (f n) + 1 := by
    apply exitTime_le (k := exitTime f S (f n) + 1)
    rw [hstep2]
    exact exitTime_mem hfex
  omega

/-- The exit set of `S` (the points of `S` whose orbit later leaves `S`) does not belong to `U`. It splits into
two classes by the parity of the exit time, and along the orbit the parity flips, so each class is self-avoiding. -/
private lemma exit_set_not_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U) (S : Set ℕ) :
    {n | n ∈ S ∧ ∃ k, f^[k] n ∉ S} ∉ U := by
  have hsplit : {n | n ∈ S ∧ ∃ k, f^[k] n ∉ S} =
      {n | n ∈ S ∧ (∃ k, f^[k] n ∉ S) ∧ exitTime f S n % 2 = 1} ∪
        {n | n ∈ S ∧ (∃ k, f^[k] n ∉ S) ∧ exitTime f S n % 2 = 0} := by
    ext n
    simp only [Set.mem_ofPred_eq, Set.mem_union]
    constructor
    · rintro ⟨h1, h2⟩
      rcases Nat.mod_two_eq_zero_or_one (exitTime f S n) with h | h
      · exact Or.inr ⟨h1, h2, h⟩
      · exact Or.inl ⟨h1, h2, h⟩
    · rintro (⟨h1, h2, _⟩ | ⟨h1, h2, _⟩)
      · exact ⟨h1, h2⟩
      · exact ⟨h1, h2⟩
  rw [hsplit]
  apply not_mem_of_union_self_avoiding hU
  · intro n hn hfn
    obtain ⟨h1, h2, h3⟩ := hn
    obtain ⟨_, _, h3'⟩ := hfn
    have := exitTime_succ h1 h2
    omega
  · intro n hn hfn
    obtain ⟨h1, h2, h3⟩ := hn
    obtain ⟨_, _, h3'⟩ := hfn
    have := exitTime_succ h1 h2
    omega

/-- On the decreasing set `{n | f n < n}` every orbit eventually leaves the set, since a strictly decreasing
sequence of natural numbers cannot stay forever. -/
private lemma decreasing_exit (f : ℕ → ℕ) (n : ℕ) : ∃ k, f^[k] n ∉ {x | f x < x} := by
  by_contra h
  have hall : ∀ k, f^[k] n ∈ {x | f x < x} := fun k => by
    by_contra hk
    exact h ⟨k, hk⟩
  have bound : ∀ k, f^[k] n + k ≤ n := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have hk : f (f^[k] n) < f^[k] n := hall k
      have hs : f^[k + 1] n = f (f^[k] n) := Function.iterate_succ_apply' f k n
      omega
  have := bound (n + 1)
  omega

/-- Along an orbit that stays in `{y | y < f y}`, the iterates of `f` form a strictly increasing sequence. -/
private lemma strictMono_orbit {f : ℕ → ℕ} {x : ℕ} (hx : ∀ k, f^[k] x ∈ {y | y < f y}) :
    StrictMono (fun a => f^[a] x) := by
  apply strictMono_nat_of_lt_succ
  intro a
  have hs : f^[a + 1] x = f (f^[a] x) := Function.iterate_succ_apply' f a x
  show f^[a] x < f^[a + 1] x
  rw [hs]
  exact hx a

/-- Two witnesses that the orbits of `m` and `n` meet have sums of the same parity, when the orbit of `n`
is increasing: the orbit of `n` is injective, so the two witnesses differ by a shift that preserves parity. -/
private lemma parity_aux {f : ℕ → ℕ} {m n : ℕ} (hn : ∀ k, f^[k] n ∈ {y | y < f y})
    {k k' j j' : ℕ} (h1 : f^[k] m = f^[k'] n) (h2 : f^[j] m = f^[j'] n) (hkj : k ≤ j) :
    (k + k') % 2 = (j + j') % 2 := by
  have hinj := (strictMono_orbit hn).injective
  have e1 : f^[j] m = f^[j - k + k] m := by
    rw [Nat.sub_add_cancel hkj]
  have e2 : f^[j - k + k] m = f^[j - k] (f^[k] m) := Function.iterate_add_apply f (j - k) k m
  have e3 : f^[j - k] (f^[k] m) = f^[j - k + k'] n := by
    rw [h1]
    exact (Function.iterate_add_apply f (j - k) k' n).symm
  have e4 : f^[j'] n = f^[j - k + k'] n := by
    rw [← h2, e1, e2, e3]
  have e5 : j' = j - k + k' := hinj e4
  omega

private lemma parity_of_witnesses {f : ℕ → ℕ} {m n : ℕ} (hn : ∀ k, f^[k] n ∈ {y | y < f y})
    {k k' j j' : ℕ} (h1 : f^[k] m = f^[k'] n) (h2 : f^[j] m = f^[j'] n) :
    (k + k') % 2 = (j + j') % 2 := by
  rcases le_total k j with h | h
  · exact parity_aux hn h1 h2 h
  · exact (parity_aux hn h2 h1 h).symm

/-- A base point for the orbit of `n`: the least point whose orbit stays increasing and whose orbit meets the
orbit of `n`. -/
private noncomputable def baseOf (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  sInf {m | (∀ k, f^[k] m ∈ {y | y < f y}) ∧ ∃ k k', f^[k] m = f^[k'] n}

private lemma baseOf_spec {f : ℕ → ℕ} {n : ℕ} (hn : ∀ k, f^[k] n ∈ {y | y < f y}) :
    (∀ k, f^[k] (baseOf f n) ∈ {y | y < f y}) ∧ ∃ k k', f^[k] (baseOf f n) = f^[k'] n := by
  have hne : Set.Nonempty {m | (∀ k, f^[k] m ∈ {y | y < f y}) ∧ ∃ k k', f^[k] m = f^[k'] n} :=
    ⟨n, hn, 0, 0, rfl⟩
  exact Nat.sInf_mem (s := {m | (∀ k, f^[k] m ∈ {y | y < f y}) ∧ ∃ k k', f^[k] m = f^[k'] n}) hne

/-- The base point of `f n` is the base point of `n`: both are the least point of the same set. -/
private lemma baseOf_succ (f : ℕ → ℕ) (n : ℕ) : baseOf f (f n) = baseOf f n := by
  unfold baseOf
  congr 1
  ext m
  constructor
  · rintro ⟨hI, k, k', h⟩
    exact ⟨hI, k, k' + 1, h.trans (Function.iterate_succ_apply f k' n).symm⟩
  · rintro ⟨hI, k, k', h⟩
    cases k' with
    | zero => exact ⟨hI, k + 1, 0, by simp [Function.iterate_succ_apply', h]⟩
    | succ j => exact ⟨hI, k, j, h.trans (Function.iterate_succ_apply f j n)⟩

/-- The points whose whole orbit stays in `{y | y < f y}` and which never leave it do not belong to `U`.
They are split into two classes by the parity of the path joining each point to its base point; along the
orbit the parity flips, so each class is self-avoiding. -/
private lemma increasing_forever_not_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U) :
    {n | ∀ k, f^[k] n ∈ {y | y < f y}} ∉ U := by
  intro hW
  have hA : ∀ n ∈ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
      ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0},
      f n ∉ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} := by
    intro n hn hfn
    obtain ⟨hI, k, k', hk, hkpar⟩ := hn
    obtain ⟨-, j, j', hw, hjpar⟩ := hfn
    rw [baseOf_succ] at hw
    have hw' : f^[j] (baseOf f n) = f^[j' + 1] n :=
      hw.trans (Function.iterate_succ_apply f j' n).symm
    have hpar := parity_of_witnesses hI hk hw'
    omega
  have hB : ∀ n ∈ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
      ¬ ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0},
      f n ∉ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ¬ ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} := by
    intro n hn hfn
    obtain ⟨hI, hnot⟩ := hn
    obtain ⟨-, hnot'⟩ := hfn
    rw [baseOf_succ] at hnot'
    obtain ⟨-, k, k', hk⟩ := baseOf_spec hI
    have hodd : (k + k') % 2 = 1 := by
      by_contra hc
      exact hnot ⟨k, k', hk, by omega⟩
    cases k' with
    | zero =>
      exact hnot' ⟨k + 1, 0, by simp [Function.iterate_succ_apply', hk], by omega⟩
    | succ j =>
      exact hnot' ⟨k, j, hk.trans (Function.iterate_succ_apply f j n), by omega⟩
  have hsub : {n | ∀ k, f^[k] n ∈ {y | y < f y}} ⊆
      {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} ∪
      {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ¬ ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} := by
    intro n hn
    by_cases h : ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0
    · exact Set.mem_union_left _ ⟨hn, h⟩
    · exact Set.mem_union_right _ ⟨hn, h⟩
  exact not_mem_of_union_self_avoiding hU hA hB (Filter.mem_of_superset hW hsub)

/-- The increasing set `{n | n < f n}` does not belong to `U`. The points of it whose orbit eventually leaves
the set form a set not in `U` by the exit argument, and the points whose whole orbit stays in it form a set not
in `U` by the parity argument; these two sets cover the increasing set. -/
private lemma increasing_not_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U) :
    {x | x < f x} ∉ U := by
  intro hIU
  have hI0c : {n | n ∈ {x | x < f x} ∧ ∃ k, f^[k] n ∉ {x | x < f x}}ᶜ ∈ U :=
    Ultrafilter.compl_mem_iff_notMem.mpr (exit_set_not_mem hU {x | x < f x})
  have hIw : {n | ∀ k, f^[k] n ∈ {y | y < f y}} ∈ U := by
    refine Filter.mem_of_superset (Filter.inter_mem hIU hI0c) ?_
    intro n hn k
    by_contra hk
    exact hn.2 ⟨hn.1, k, hk⟩
  exact increasing_forever_not_mem hU hIw

/-- Halbeisen 11.22. For every ultrafilter `U` on `ω` and every function `f : ω → ω`, if the image of `U`
under `f` is `U` itself, then the set of `n` with `f n = n` belongs to `U`. -/
theorem fixedPoints_mem_of_imageUltrafilter_eq (U : Ultrafilter ℕ) (f : ℕ → ℕ)
    (hf : imageUltrafilter f U = U) : {n : ℕ | f n = n} ∈ U := by
  have hU := preimage_mem_of_image_eq hf
  by_contra hE
  have hEc : {n : ℕ | f n = n}ᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr hE
  have hsub : {n : ℕ | f n = n}ᶜ ⊆ {x | f x < x} ∪ {x | x < f x} := by
    intro n hn
    rcases lt_or_gt_of_ne (show f n ≠ n from hn) with h | h
    · exact Set.mem_union_left _ h
    · exact Set.mem_union_right _ h
  rcases Ultrafilter.union_mem_iff.mp (Filter.mem_of_superset hEc hsub) with hD | hI
  · have hDexit : {n | n ∈ {x | f x < x} ∧ ∃ k, f^[k] n ∉ {x | f x < x}} ∈ U :=
      Filter.mem_of_superset hD (fun n hn => ⟨hn, decreasing_exit f n⟩)
    exact exit_set_not_mem hU {x | f x < x} hDexit
  · exact increasing_not_mem hU hI

end Halbeisen
