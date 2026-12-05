/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.23: mutual Rudin–Keisler reducibility of ultrafilters

Item 11.23 says that two ultrafilters on `ω` which are each Rudin–Keisler reducible to the other are
isomorphic in the Rudin–Keisler sense. The Lean statement takes two `Ultrafilter ℕ` (all ultrafilters
on `ω`, as the book has it, with no freeness hypothesis) and the two glossary relations `RudinKeislerLE`
and `IsomorphicUltrafilters`, with no extra hypotheses.

The statement uses no Cited, Related Result or Unproved proposition, so no earlier item file is imported.
The argument needs the fixed-point lemma of item 11.22 (for the composite `f ∘ g`). That lemma is proved
here, privately, from scratch, so this file does not depend on the separate file for 11.22.

The proof has three parts. First, an ultrafilter that is invariant under a function `f` (`f(U) = U`)
contains a set on which `f` fixes every point, by a case split on whether `f n` is below, equal to, or
above `n`; the decreasing and the increasing cases are each reduced to a two-colouring argument.
Second, given a set in the ultrafilter on which the composite is the identity, a bijection that agrees with
`g` on a large subset of that set is built from two equivalences of complements. Third, that bijection
witnesses the isomorphism, since the ultrafilter is determined by its image under a map that agrees with
`g` on a set in the ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Function

/-- An ultrafilter `U` with `f(U) = U` has, for every member `X`, a point `n ∈ X` with `f n ∈ X`. -/
private lemma h1123_exists_mem_image_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U)
    {X : Set ℕ} (hX : X ∈ U) : ∃ n ∈ X, f n ∈ X := by
  by_contra hcon
  push Not at hcon
  have himg : f '' X ∈ imageUltrafilter f U :=
    Ultrafilter.mem_map.mpr (Filter.mem_of_superset hX (fun n hn => ⟨n, hn, rfl⟩))
  rw [hf] at himg
  obtain ⟨n, hnX, hnf⟩ := Filter.nonempty_of_mem (Filter.inter_mem hX himg)
  obtain ⟨m, hm, rfl⟩ := hnf
  exact hcon m hm hnX

/-- If every point of `T` has an iterate leaving `T`, then `T` is not a member of `U`, where `f(U) = U`.
The exit times give a parity colouring of `T` in which `f` always changes colour. -/
private lemma h1123_not_mem_of_exits {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U)
    {T : Set ℕ} (hT : ∀ n ∈ T, ∃ k, f^[k] n ∉ T) : T ∉ U := by
  classical
  intro hTU
  have hex : ∀ n, ∃ k, f^[k] n ∉ T := fun n => by
    by_cases h : n ∈ T
    · exact hT n h
    · exact ⟨0, h⟩
  obtain ⟨d, hd⟩ : ∃ d : ℕ → ℕ, ∀ n, d n = Nat.find (hex n) := ⟨_, fun n => rfl⟩
  have hspec : ∀ n, f^[d n] n ∉ T := fun n => by
    rw [hd]
    exact Nat.find_spec (hex n)
  have hmin : ∀ n k, f^[k] n ∉ T → d n ≤ k := fun n k h => by
    rw [hd]
    exact Nat.find_min' (hex n) h
  have hpos : ∀ n, n ∈ T → 1 ≤ d n := by
    intro n hn
    by_contra h
    have h0 : d n = 0 := by omega
    have h' := hspec n
    rw [h0] at h'
    exact h' hn
  have hstep : ∀ n, n ∈ T → f n ∈ T → d n = d (f n) + 1 := by
    intro n hn hfn
    have h1 : d n ≤ d (f n) + 1 := by
      apply hmin n
      rw [Function.iterate_succ_apply]
      exact hspec (f n)
    have h2 : d (f n) + 1 ≤ d n := by
      have hm : d (f n) ≤ d n - 1 := by
        apply hmin (f n)
        have hp := hpos n hn
        have heq : f^[d n - 1] (f n) = f^[d n] n := by
          rw [← Function.iterate_succ_apply]
          congr 1
          omega
        rw [heq]
        exact hspec n
      have hp := hpos n hn
      omega
    omega
  have hcover : T = {n | n ∈ T ∧ d n % 2 = 0} ∪ {n | n ∈ T ∧ d n % 2 = 1} := by
    ext n
    simp only [Set.mem_union, Set.mem_ofPred_eq]
    constructor
    · intro hn
      rcases Nat.mod_two_eq_zero_or_one (d n) with h | h
      · exact Or.inl ⟨hn, h⟩
      · exact Or.inr ⟨hn, h⟩
    · rintro (h | h) <;> exact h.1
  rw [hcover] at hTU
  rcases Ultrafilter.union_mem_iff.mp hTU with h0 | h1
  · obtain ⟨n, ⟨hn, hn2⟩, hfn⟩ := h1123_exists_mem_image_mem hf h0
    obtain ⟨hfT, hfn2⟩ := hfn
    have := hstep n hn hfT
    omega
  · obtain ⟨n, ⟨hn, hn2⟩, hfn⟩ := h1123_exists_mem_image_mem hf h1
    obtain ⟨hfT, hfn2⟩ := hfn
    have := hstep n hn hfT
    omega

/-- The set of points that `f` strictly decreases is not a member of an ultrafilter `U` with `f(U) = U`. -/
private lemma h1123_not_mem_decreasing {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U) :
    {n : ℕ | f n < n} ∉ U := by
  apply h1123_not_mem_of_exits hf
  intro n _
  by_contra hall
  push Not at hall
  have hdec : ∀ k, f^[k] n + k ≤ n := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have h1 : f (f^[k] n) < f^[k] n := hall k
      rw [Function.iterate_succ_apply']
      omega
  have := hdec (n + 1)
  omega

/-- A set `T` in an ultrafilter `U` with `f(U) = U`, on which `f` maps `T` into itself and strictly
increases every point, cannot exist: a two-colouring of `T` in which `f` changes colour is found from
the least representative of each forward-orbit class. -/
private lemma h1123_false_of_increasing {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U)
    {T : Set ℕ} (hT : T ∈ U) (hTmap : ∀ n ∈ T, f n ∈ T) (hinc : ∀ n ∈ T, n < f n) : False := by
  classical
  have horb : ∀ b ∈ T, ∀ k, f^[k] b ∈ T := by
    intro b hb k
    induction k with
    | zero => exact hb
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact hTmap _ ih
  have hmono : ∀ b ∈ T, StrictMono (fun k => f^[k] b) := by
    intro b hb
    apply strictMono_nat_of_lt_succ
    intro k
    show f^[k] b < f^[k + 1] b
    rw [Function.iterate_succ_apply']
    exact hinc _ (horb b hb k)
  -- The parity of the exponents of a common point is determined by the orbit of `b`.
  have hW : ∀ a b, b ∈ T → ∀ k k' j j' : ℕ, f^[k] a = f^[k'] b → f^[j] a = f^[j'] b →
      (Even (k + k') ↔ Even (j + j')) := by
    intro a b hb k k' j j' h1 h2
    have hinj := (hmono b hb).injective
    rcases le_total k j with hkj | hjk
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkj
      have h3 : f^[k + d] a = f^[d] (f^[k'] b) := by
        rw [← h1, add_comm, Function.iterate_add_apply]
      have h4 : f^[j'] b = f^[d + k'] b := by
        rw [← h2, h3, Function.iterate_add_apply]
      have h5 : j' = d + k' := hinj h4
      subst h5
      simp only [Nat.even_iff]
      omega
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hjk
      have h3 : f^[j + d] a = f^[d] (f^[j'] b) := by
        rw [← h2, add_comm, Function.iterate_add_apply]
      have h4 : f^[k'] b = f^[d + j'] b := by
        rw [← h1, h3, Function.iterate_add_apply]
      have h5 : k' = d + j' := hinj h4
      subst h5
      simp only [Nat.even_iff]
      omega
  -- A representative of the forward-orbit class of each point of `T`, chosen as least.
  have hr : ∀ n, ∃ m, n ∈ T → (m ∈ T ∧ ∃ k k' : ℕ, f^[k] m = f^[k'] n) ∧
      ∀ m' ∈ T, (∃ k k' : ℕ, f^[k] m' = f^[k'] n) → m ≤ m' := by
    intro n
    by_cases hn : n ∈ T
    · have hex : ∃ m, m ∈ T ∧ ∃ k k' : ℕ, f^[k] m = f^[k'] n := ⟨n, hn, 0, 0, rfl⟩
      exact ⟨Nat.find hex, fun _ => ⟨Nat.find_spec hex, fun m' hm' hsol => Nat.find_min' hex ⟨hm', hsol⟩⟩⟩
    · exact ⟨0, fun h => absurd h hn⟩
  choose r hr using hr
  have hrf : ∀ n ∈ T, r (f n) = r n := by
    intro n hn
    have hfn : f n ∈ T := hTmap n hn
    have hiff : ∀ m, (∃ k k' : ℕ, f^[k] m = f^[k'] (f n)) ↔ (∃ k k' : ℕ, f^[k] m = f^[k'] n) := by
      intro m
      constructor
      · rintro ⟨k, k', h⟩
        exact ⟨k, k' + 1, h.trans (Function.iterate_succ_apply f k' n).symm⟩
      · rintro ⟨k, k', h⟩
        refine ⟨k + 1, k', ?_⟩
        rw [Function.iterate_succ_apply', h, ← Function.iterate_succ_apply' f k' n,
          Function.iterate_succ_apply]
    apply le_antisymm
    · exact (hr (f n) hfn).2 (r n) (hr n hn).1.1 ((hiff (r n)).mpr (hr n hn).1.2)
    · exact (hr n hn).2 (r (f n)) (hr (f n) hfn).1.1 ((hiff (r (f n))).mp (hr (f n) hfn).1.2)
  obtain ⟨C, hC⟩ : ∃ C : ℕ → Prop, ∀ n, C n ↔ ∃ k k' : ℕ, f^[k] (r n) = f^[k'] n ∧ Even (k + k') :=
    ⟨fun n => ∃ k k' : ℕ, f^[k] (r n) = f^[k'] n ∧ Even (k + k'), fun n => Iff.rfl⟩
  have hcolour : ∀ n ∈ T, C n ↔ ¬ C (f n) := by
    intro n hn
    have hfn : f n ∈ T := hTmap n hn
    obtain ⟨k1, k1', h1⟩ := (hr n hn).1.2
    have h2' := (hr (f n) hfn).1.2
    rw [hrf n hn] at h2'
    obtain ⟨k2, k2', h2⟩ := h2'
    have h3 : f^[k2] (r n) = f^[k2' + 1] n := h2.trans (Function.iterate_succ_apply f k2' n).symm
    have hCn : C n ↔ Even (k1 + k1') := by
      rw [hC]
      constructor
      · rintro ⟨j, j', hj, hev⟩
        exact (hW (r n) n hn k1 k1' j j' h1 hj).mpr hev
      · intro hev
        exact ⟨k1, k1', h1, hev⟩
    have hCfn : C (f n) ↔ Even (k2 + k2') := by
      rw [hC, hrf n hn]
      constructor
      · rintro ⟨j, j', hj, hev⟩
        exact (hW (r n) (f n) hfn k2 k2' j j' h2 hj).mpr hev
      · intro hev
        exact ⟨k2, k2', h2, hev⟩
    have hX := hW (r n) n hn k1 k1' k2 (k2' + 1) h1 h3
    have hX' : Even (k1 + k1') ↔ ¬ Even (k2 + k2') := by
      rw [hX, show k2 + (k2' + 1) = (k2 + k2') + 1 by ring, Nat.even_add_one]
    rw [hCn, hCfn]
    exact hX'
  have hA : {n | n ∈ T ∧ C n} ∪ {n | n ∈ T ∧ ¬ C n} = T := by
    ext n
    simp only [Set.mem_union, Set.mem_ofPred_eq]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hn
      by_cases hc : C n
      · exact Or.inl ⟨hn, hc⟩
      · exact Or.inr ⟨hn, hc⟩
  rw [← hA] at hT
  rcases Ultrafilter.union_mem_iff.mp hT with hAU | hBU
  · obtain ⟨n, ⟨hn, hcn⟩, hfn⟩ := h1123_exists_mem_image_mem hf hAU
    exact ((hcolour n hn).mp hcn) hfn.2
  · obtain ⟨n, ⟨hn, hcn⟩, hfn⟩ := h1123_exists_mem_image_mem hf hBU
    exact hcn ((hcolour n hn).mpr hfn.2)

/-- Lemma 11.22 of the book, proved privately here. If `f(U) = U` for an ultrafilter `U` on `ω`, then the
set of fixed points of `f` belongs to `U`. -/
private lemma h1123_fixed_mem (U : Ultrafilter ℕ) (f : ℕ → ℕ) (hf : imageUltrafilter f U = U) :
    {n : ℕ | f n = n} ∈ U := by
  classical
  by_contra hE
  have hcompl : {n : ℕ | f n = n}ᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr hE
  have hcov : {n : ℕ | f n = n}ᶜ = {n : ℕ | f n < n} ∪ {n : ℕ | n < f n} := by
    ext n
    simp only [Set.mem_compl_iff, Set.mem_union, Set.mem_ofPred_eq]
    omega
  rw [hcov] at hcompl
  rcases Ultrafilter.union_mem_iff.mp hcompl with hD | hI
  · exact h1123_not_mem_decreasing hf hD
  · have hI0 : {n : ℕ | n < f n ∧ ∃ k, f^[k] n ∉ {m : ℕ | m < f m}} ∉ U :=
      h1123_not_mem_of_exits hf (fun n hn => by
        obtain ⟨_, k, hk⟩ := hn
        exact ⟨k, fun hmem => hk hmem.1⟩)
    have hsplit : {m : ℕ | m < f m} = {n : ℕ | n < f n ∧ ∃ k, f^[k] n ∉ {m : ℕ | m < f m}} ∪
        {n : ℕ | n < f n ∧ ∀ k, f^[k] n ∈ {m : ℕ | m < f m}} := by
      ext n
      simp only [Set.mem_union, Set.mem_ofPred_eq]
      constructor
      · intro hn
        by_cases h : ∃ k, f^[k] n ∉ {m : ℕ | m < f m}
        · exact Or.inl ⟨hn, h⟩
        · push Not at h
          exact Or.inr ⟨hn, h⟩
      · rintro (h | h) <;> exact h.1
    rw [hsplit] at hI
    rcases Ultrafilter.union_mem_iff.mp hI with hI0' | hIw
    · exact absurd hI0' hI0
    · refine h1123_false_of_increasing hf hIw ?_ (fun n hn => hn.1)
      intro n hn
      obtain ⟨hn1, hn2⟩ := hn
      have h1 : f n ∈ {m : ℕ | m < f m} := hn2 1
      refine ⟨h1, fun k => ?_⟩
      rw [← Function.iterate_succ_apply]
      exact hn2 (k + 1)

/-- An infinite set splits into two disjoint infinite pieces whose union is the whole set. -/
private lemma h1123_exists_split_infinite {S : Set ℕ} (hS : S.Infinite) :
    ∃ P Q : Set ℕ, P ∪ Q = S ∧ Disjoint P Q ∧ P.Infinite ∧ Q.Infinite := by
  classical
  let e := Set.Infinite.natEmbedding S hS
  let φ : ℕ → ℕ := fun k => (e k : ℕ)
  have hφinj : Function.Injective φ := fun a b h => e.injective (Subtype.ext h)
  have hφS : ∀ k, φ k ∈ S := fun k => (e k).2
  have hPmem : ∀ k, φ (2 * k) ∈ {s | s ∈ S ∧ ∃ k, φ (2 * k) = s} := fun k => ⟨hφS _, k, rfl⟩
  have hQmem : ∀ k, φ (2 * k + 1) ∈ {s | s ∈ S ∧ ¬ ∃ k, φ (2 * k) = s} := by
    intro k
    refine ⟨hφS _, ?_⟩
    rintro ⟨j, hj⟩
    have := hφinj hj
    omega
  refine ⟨{s | s ∈ S ∧ ∃ k, φ (2 * k) = s}, {s | s ∈ S ∧ ¬ ∃ k, φ (2 * k) = s}, ?_, ?_, ?_, ?_⟩
  · ext s
    simp only [Set.mem_union, Set.mem_ofPred_eq]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hs
      by_cases h : ∃ k, φ (2 * k) = s
      · exact Or.inl ⟨hs, h⟩
      · exact Or.inr ⟨hs, h⟩
  · rw [Set.disjoint_left]
    rintro s ⟨_, h1⟩ ⟨_, h2⟩
    exact h2 h1
  · refine Set.infinite_of_injective_forall_mem (f := fun k => φ (2 * k)) ?_ hPmem
    intro a b h
    have := hφinj h
    omega
  · refine Set.infinite_of_injective_forall_mem (f := fun k => φ (2 * k + 1)) ?_ hQmem
    intro a b h
    have := hφinj h
    omega

/-- Given a member `S` of an ultrafilter on which `g` is injective, some member `x ⊆ S` of the
ultrafilter has infinite complement and infinite complement of its image under `g`. -/
private lemma h1123_exists_good_subset {U : Ultrafilter ℕ} {g : ℕ → ℕ} {S : Set ℕ} (hS : S ∈ U)
    (hinj : Set.InjOn g S) :
    ∃ x ∈ U, x ⊆ S ∧ xᶜ.Infinite ∧ (g '' x)ᶜ.Infinite := by
  by_cases hfin : S.Finite
  · exact ⟨S, hS, subset_rfl, hfin.infinite_compl, (hfin.image g).infinite_compl⟩
  · have hSinf : S.Infinite := hfin
    obtain ⟨P, Q, hPQ, hdisj, hPi, hQi⟩ := h1123_exists_split_infinite hSinf
    have hPS : P ⊆ S := by
      rw [← hPQ]
      exact Set.subset_union_left
    have hQS : Q ⊆ S := by
      rw [← hPQ]
      exact Set.subset_union_right
    have hU : P ∪ Q ∈ U := by
      rw [hPQ]
      exact hS
    have key : ∀ x y : Set ℕ, x ⊆ S → y ⊆ S → Disjoint x y → y.Infinite →
        xᶜ.Infinite ∧ (g '' x)ᶜ.Infinite := by
      intro x y hxS hyS hxy hyi
      constructor
      · exact Set.Infinite.mono (fun a ha hax => Set.disjoint_left.mp hxy hax ha) hyi
      · refine Set.Infinite.mono ?_ (Set.Infinite.image (hinj.mono hyS) hyi)
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
        have hba : b = a := hinj (hxS hb) (hyS ha) hab
        subst hba
        exact Set.disjoint_left.mp hxy hb ha
    rcases Ultrafilter.union_mem_iff.mp hU with hP | hQ
    · obtain ⟨h1, h2⟩ := key P Q hPS hQS hdisj hQi
      exact ⟨P, hP, hPS, h1, h2⟩
    · obtain ⟨h1, h2⟩ := key Q P hQS hPS hdisj.symm hPi
      exact ⟨Q, hQ, hQS, h1, h2⟩

/-- If `g` is injective on `x` and both complements are infinite, some permutation of `ℕ` agrees with
`g` on `x`. -/
private lemma h1123_exists_equiv_extend {g : ℕ → ℕ} {x : Set ℕ} (hinj : Set.InjOn g x)
    (h1 : xᶜ.Infinite) (h2 : (g '' x)ᶜ.Infinite) :
    ∃ e : ℕ ≃ ℕ, ∀ n ∈ x, e n = g n := by
  classical
  have := h1.to_subtype
  have := h2.to_subtype
  obtain ⟨eb⟩ := (nonempty_equiv_of_countable : Nonempty (↥xᶜ ≃ ↥(g '' x)ᶜ))
  let ea : {n // n ∈ x} ≃ {n // n ∈ g '' x} := Equiv.Set.imageOfInjOn g x hinj
  let eb' : {n // ¬ (n ∈ x)} ≃ {n // ¬ (n ∈ g '' x)} := eb
  refine ⟨Equiv.subtypeCongr ea eb', fun n hn => ?_⟩
  simp [Equiv.subtypeCongr, hn]
  rfl

/-- Halbeisen 11.23. If each of two ultrafilters on `ω` is Rudin–Keisler reducible to the other, then the
two ultrafilters are isomorphic. -/
theorem isomorphicUltrafilters_of_rudinKeislerLE_of_rudinKeislerLE (U V : Ultrafilter ℕ)
    (hUV : RudinKeislerLE U V) (hVU : RudinKeislerLE V U) : IsomorphicUltrafilters U V := by
  classical
  unfold RudinKeislerLE at hUV hVU
  obtain ⟨f, hf⟩ := hUV
  obtain ⟨g, hg⟩ := hVU
  have hf' : U = Ultrafilter.map f V := hf
  have hg' : V = Ultrafilter.map g U := hg
  have hcomp : imageUltrafilter (fun n => f (g n)) U = U := by
    show Ultrafilter.map (fun n => f (g n)) U = U
    rw [show Ultrafilter.map (fun n => f (g n)) U = Ultrafilter.map f (Ultrafilter.map g U) from
      (Ultrafilter.map_map U g f).symm, ← hg', ← hf']
  have hinj : Set.InjOn g {n | f (g n) = n} := by
    intro a ha b hb hab
    have ha' : f (g a) = a := ha
    have hb' : f (g b) = b := hb
    calc a = f (g a) := ha'.symm
      _ = f (g b) := by rw [hab]
      _ = b := hb'
  obtain ⟨x, hxU, hxS, hxi1, hxi2⟩ :=
    h1123_exists_good_subset (h1123_fixed_mem U _ hcomp) hinj
  obtain ⟨e, he⟩ := h1123_exists_equiv_extend (hinj.mono hxS) hxi1 hxi2
  have hle : (Ultrafilter.map e U : Filter ℕ) ≤ V := by
    rw [Filter.le_def]
    intro s hs
    have hs' : s ∈ Ultrafilter.map g U := by
      rw [← hg']
      exact hs
    have hgs : g ⁻¹' s ∈ U := Ultrafilter.mem_map.mp hs'
    exact Ultrafilter.mem_map.mpr (Filter.mem_of_superset (Filter.inter_mem hxU hgs) (fun n hn => by
      show e n ∈ s
      rw [he n hn.1]
      exact hn.2))
  have hVe : Ultrafilter.map e U = V := Ultrafilter.eq_of_le hle
  refine ⟨e.symm, e.symm.bijective, ?_⟩
  show U = Ultrafilter.map e.symm V
  rw [← hVe, Ultrafilter.map_map]
  simp

end Halbeisen
