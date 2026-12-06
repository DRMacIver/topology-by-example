/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.isomorphic_iff_mutual_rk: isomorphic ultrafilters are mutually Rudin–Keisler reducible

Unnumbered claim in the text after Theorem 11.23: two ultrafilters on `ω` are isomorphic exactly when each is
Rudin–Keisler reducible to the other. The Lean statement takes two `Ultrafilter ℕ` (all ultrafilters on `ω`, as
the book has it, with no freeness hypothesis) and states the equivalence with the glossary relations
`IsomorphicUltrafilters` and `RudinKeislerLE`, with no extra hypotheses.

The forward direction is immediate: an isomorphism is a bijection `f` with `U = f(V)`, and its inverse gives
`V = f⁻¹(U)`. The backward direction is the book's Theorem 11.23. The book proves it from its Lemma 11.22 (an
ultrafilter fixed by a function is fixed by the identity on one of its members) and a bijection-extension
argument. The items that state these results carry no proofs in this repository yet, so they are not imported;
the proofs of both are given here as private declarations, following the book's arguments; the items themselves are
separate files and are not imported.

Lemma 11.22 is proved by splitting `ℕ` into the sets where the function decreases, fixes and increases each
point. Each of the two non-fixed sets is ruled out by a parity colouring that flips along the function, which an
ultrafilter fixed by the function cannot admit. The increasing part is split further, according to whether the
forward orbit of a point stays in that part forever. The forward orbits that stay there are coloured by the parity
of the meeting pair for their least common root.

Theorem 11.23 then takes a member `A` of the ultrafilter on which the composite is the identity, so that the first
map is injective there. It splits off a member of the ultrafilter whose complement is infinite in the original
set, extends the resulting partial bijection to a permutation of `ω` by a bijection of the two infinite
complements, and checks that the permutation transports the ultrafilter as required. The principal case is
handled directly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-! ### Iterates and parity -/

private theorem iter_succ_left (h : ℕ → ℕ) (k n : ℕ) : h^[k] (h n) = h^[k + 1] n :=
  (Function.iterate_succ_apply h k n).symm

private theorem iter_succ_right (h : ℕ → ℕ) (k n : ℕ) : h^[k + 1] n = h (h^[k] n) :=
  Function.iterate_succ_apply' h k n

private theorem bool_ne_not : ∀ x b : Bool, x ≠ b → x = !b := by
  decide

/-- If every point of `D` strictly decreases under `h`, every point has an iterate outside `D`. -/
private theorem exists_exit_of_decreasing (h : ℕ → ℕ) (D : Set ℕ) (hD : ∀ n ∈ D, h n < n) (n : ℕ) :
    ∃ k, h^[k] n ∉ D := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases hn : n ∈ D
    · obtain ⟨k, hk⟩ := ih (h n) (hD n hn)
      exact ⟨k + 1, by rw [← iter_succ_left]; exact hk⟩
    · exact ⟨0, hn⟩

private def parityBit (k : ℕ) : Bool := decide (k % 2 = 1)

private theorem parityBit_succ (a : ℕ) : parityBit (a + 1) ≠ parityBit a := by
  unfold parityBit
  rcases Nat.mod_two_eq_zero_or_one a with h0 | h0
  · have h1 : (a + 1) % 2 = 1 := by omega
    rw [h1, h0]
    decide
  · have h1 : (a + 1) % 2 = 0 := by omega
    rw [h1, h0]
    decide

open Classical in
/-- The first time the orbit of `n` under `h` leaves `S` (zero when it never does). -/
private noncomputable def exitTime (h : ℕ → ℕ) (S : Set ℕ) (n : ℕ) : ℕ :=
  if hex : ∃ k, h^[k] n ∉ S then Nat.find hex else 0

open Classical in
private theorem exitTime_eq (h : ℕ → ℕ) (S : Set ℕ) (n : ℕ) (hex : ∃ k, h^[k] n ∉ S) :
    exitTime h S n = Nat.find hex := by
  unfold exitTime
  split_ifs
  rfl

open Classical in
/-- Along the exit times of a set `S`, the parity flips under `h` at each point of `S`. -/
private theorem exitParity_flip (h : ℕ → ℕ) (S : Set ℕ) (n : ℕ) (hn : n ∈ S)
    (hex : ∃ k, h^[k] n ∉ S) :
    parityBit (exitTime h S (h n)) ≠ parityBit (exitTime h S n) := by
  have hK : h^[Nat.find hex] n ∉ S := Nat.find_spec hex
  have hpos : 1 ≤ Nat.find hex := by
    rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
    · rw [h0, Function.iterate_zero_apply] at hK
      exact absurd hn hK
    · exact h0
  have hsh : h^[Nat.find hex - 1] (h n) = h^[Nat.find hex] n := by
    rw [iter_succ_left, Nat.sub_add_cancel hpos]
  have hex' : ∃ k, h^[k] (h n) ∉ S := ⟨Nat.find hex - 1, by rw [hsh]; exact hK⟩
  have hfin : exitTime h S (h n) = Nat.find hex - 1 := by
    rw [exitTime_eq h S (h n) hex']
    apply le_antisymm
    · exact Nat.find_min' hex' (by rw [hsh]; exact hK)
    · by_contra hlt
      have hlt' := not_le.mp hlt
      have h1 := Nat.find_spec hex'
      rw [iter_succ_left] at h1
      have h2 := Nat.find_min hex (show Nat.find hex' + 1 < Nat.find hex by omega)
      exact h2 h1
  have e1 : exitTime h S (h n) + 1 = exitTime h S n := by
    rw [hfin, exitTime_eq h S n hex]
    omega
  have key := parityBit_succ (exitTime h S (h n))
  rw [e1] at key
  exact key.symm

/-- A colouring that flips along `h` on a set in an ultrafilter fixed by `h` is impossible. -/
private theorem no_flip (V : Ultrafilter ℕ) (h : ℕ → ℕ) (hV : Ultrafilter.map h V = V)
    (W : Set ℕ) (hW : W ∈ V) (c : ℕ → Bool) (hc : ∀ n ∈ W, c (h n) ≠ c n) : False := by
  have key : ∀ b : Bool, (W ∩ {n | c n = b}) ∈ V → False := by
    intro b hA
    have hpre : {n | c n = !b} ∈ Ultrafilter.map h V := by
      rw [Ultrafilter.mem_map]
      apply Filter.mem_of_superset hA
      intro n hn
      have hcb : c n = b := hn.2
      have hne := hc n hn.1
      rw [hcb] at hne
      exact bool_ne_not _ _ hne
    rw [hV] at hpre
    have hpre2 : {n | c n = b} ∈ V := Filter.mem_of_superset hA (fun n hn => hn.2)
    have hempty : ({n | c n = !b} ∩ {n | c n = b} : Set ℕ) ∈ V := Filter.inter_mem hpre hpre2
    have hE : ({n | c n = !b} ∩ {n | c n = b} : Set ℕ) = ∅ := by
      apply Set.eq_empty_of_forall_notMem
      intro n hn
      have h1 : c n = !b := hn.1
      have h2 : c n = b := hn.2
      rw [h1] at h2
      cases b <;> simp at h2
    rw [hE] at hempty
    exact Filter.empty_notMem (V : Filter ℕ) hempty
  have h1 : (W ∩ {n | c n = true}) ∪ (W ∩ {n | c n = false}) ∈ V := by
    apply Filter.mem_of_superset hW
    intro n hn
    cases hcn : c n
    · exact Or.inr ⟨hn, hcn⟩
    · exact Or.inl ⟨hn, hcn⟩
  rcases Ultrafilter.union_mem_iff.mp h1 with h2 | h2
  · exact key true h2
  · exact key false h2

/-! ### Roots of forward orbits -/

/-- The points whose forward orbit meets the forward orbit of `n`. -/
private def rootSet (h : ℕ → ℕ) (n : ℕ) : Set ℕ := {m | ∃ k k', h^[k] m = h^[k'] n}

private noncomputable def rootOf (h : ℕ → ℕ) (n : ℕ) : ℕ := sInf (rootSet h n)

/-- The parity of the meeting pair for the root of `n` is odd. -/
private def oddRoot (h : ℕ → ℕ) (n : ℕ) : Prop :=
  ∃ k k', h^[k] (rootOf h n) = h^[k'] n ∧ (k + k') % 2 = 1

private theorem rootSet_map (h : ℕ → ℕ) (n : ℕ) : rootSet h (h n) = rootSet h n := by
  ext m
  simp only [rootSet, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨k, k', hkk⟩
    exact ⟨k, k' + 1, by rw [hkk, iter_succ_left]⟩
  · rintro ⟨k, k', hkk⟩
    cases k' with
    | zero => exact ⟨k + 1, 0, by rw [iter_succ_right, hkk]; rfl⟩
    | succ j => exact ⟨k, j, by rw [hkk, iter_succ_left]⟩

private theorem rootOf_map (h : ℕ → ℕ) (n : ℕ) : rootOf h (h n) = rootOf h n := by
  unfold rootOf
  rw [rootSet_map]

private theorem rootOf_spec (h : ℕ → ℕ) (n : ℕ) : ∃ k k', h^[k] (rootOf h n) = h^[k'] n :=
  Nat.sInf_mem (⟨n, show ∃ k k', h^[k] n = h^[k'] n from ⟨0, 0, rfl⟩⟩ : (rootSet h n).Nonempty)

/-- Any meeting pair for `n` and a root `m` of a point after `n` in the orbit gives a pair for `h n`
with the opposite parity. -/
private theorem pair_succ (h : ℕ → ℕ) (m n k k' : ℕ) (hkk : h^[k] m = h^[k'] n) :
    ∃ a b, h^[a] m = h^[b] (h n) ∧ (a + b) % 2 = (k + k' + 1) % 2 := by
  cases k' with
  | zero => exact ⟨k + 1, 0, by rw [iter_succ_right, hkk]; rfl, by omega⟩
  | succ j => exact ⟨k, j, by rw [hkk, iter_succ_left], by omega⟩

private theorem orbit_strictMono (h : ℕ → ℕ) (n : ℕ) (hgood : ∀ i, h^[i] n < h (h^[i] n)) :
    StrictMono (fun i => h^[i] n) := by
  apply strictMono_nat_of_lt_succ
  intro i
  show h^[i] n < h^[i + 1] n
  rw [iter_succ_right]
  exact hgood i

/-- Two meeting pairs of points `m` and `n` with `n` having a strictly increasing orbit have equal parity. -/
private theorem parity_of_pairs (h : ℕ → ℕ) (n m k k' j j' : ℕ)
    (hsm : StrictMono (fun i => h^[i] n))
    (hkk : h^[k] m = h^[k'] n) (hjj : h^[j] m = h^[j'] n) (hkj : k ≤ j) :
    (k + k') % 2 = (j + j') % 2 := by
  have e1 : h^[j] m = h^[j - k] (h^[k] m) := by
    rw [← Function.iterate_add_apply]
    congr 1
    omega
  have e2 : h^[j'] n = h^[j - k + k'] n := by
    rw [← hjj, e1, hkk, Function.iterate_add_apply]
  have hj' : j' = j - k + k' :=
    hsm.injective (show (fun i => h^[i] n) j' = (fun i => h^[i] n) (j - k + k') from e2)
  omega

private theorem parity_of_pairs' (h : ℕ → ℕ) (n m k k' j j' : ℕ)
    (hsm : StrictMono (fun i => h^[i] n))
    (hkk : h^[k] m = h^[k'] n) (hjj : h^[j] m = h^[j'] n) :
    (k + k') % 2 = (j + j') % 2 := by
  rcases le_total k j with hkj | hjk
  · exact parity_of_pairs h n m k k' j j' hsm hkk hjj hkj
  · exact (parity_of_pairs h n m j j' k k' hsm hjj hkk hjk).symm

/-- Along the forward orbit of a point whose orbit increases, the root parity flips from `n` to `h n`. -/
private theorem oddRoot_map (h : ℕ → ℕ) (n : ℕ) (hgood : ∀ i, h^[i] n < h (h^[i] n)) :
    oddRoot h (h n) ↔ ¬ oddRoot h n := by
  have hgood' : ∀ i, h^[i] (h n) < h (h^[i] (h n)) := fun i => by
    rw [iter_succ_left]
    exact hgood (i + 1)
  have hsm := orbit_strictMono h n hgood
  have hsm' := orbit_strictMono h (h n) hgood'
  have hroot : rootOf h (h n) = rootOf h n := rootOf_map h n
  obtain ⟨k, k', hkk⟩ := rootOf_spec h n
  obtain ⟨a, b, hab, hpar⟩ := pair_succ h (rootOf h n) n k k' hkk
  unfold oddRoot
  rw [hroot]
  constructor
  · rintro ⟨j, j', hjj, hodd⟩ ⟨k2, k2', hk2, hodd2⟩
    have p1 := parity_of_pairs' h (h n) (rootOf h n) a b j j' hsm' hab hjj
    have p2 := parity_of_pairs' h n (rootOf h n) k2 k2' k k' hsm hk2 hkk
    omega
  · intro hn
    refine ⟨a, b, hab, ?_⟩
    by_contra hc
    exact hn ⟨k, k', hkk, by omega⟩

/-! ### Lemma 11.22: an ultrafilter fixed by a function is fixed pointwise on one of its members -/

open Classical in
private theorem fixed_mem_of_map_eq (V : Ultrafilter ℕ) (h : ℕ → ℕ)
    (hV : Ultrafilter.map h V = V) : {n | h n = n} ∈ V := by
  -- decreasing points
  have hD : {n | h n < n} ∉ V := by
    intro hDV
    exact no_flip V h hV {n | h n < n} hDV
      (fun m => parityBit (exitTime h {n | h n < n} m))
      (fun n hn => exitParity_flip h {n | h n < n} n hn
        (exists_exit_of_decreasing h {n | h n < n} (fun n hn => hn) n))
  -- increasing points whose orbit leaves the increasing set
  have hI0 : {n | n < h n ∧ ∃ k, h^[k] n ∉ {n | n < h n}} ∉ V := by
    intro hV0
    exact no_flip V h hV _ hV0 (fun m => parityBit (exitTime h {n | n < h n} m))
      (fun n hn => exitParity_flip h {n | n < h n} n hn.1 hn.2)
  -- increasing points whose whole forward orbit stays increasing
  have hIw : {n | ∀ i, h^[i] n ∈ {n | n < h n}} ∉ V := by
    intro hWV
    exact no_flip V h hV _ hWV (fun m => decide (oddRoot h m)) (fun n hn => by
      have hf := oddRoot_map h n hn
      show decide (oddRoot h (h n)) ≠ decide (oddRoot h n)
      rw [Ne, decide_eq_decide]
      tauto)
  have hIsub : {n | n < h n} ⊆
      {n | n < h n ∧ ∃ k, h^[k] n ∉ {n | n < h n}} ∪ {n | ∀ i, h^[i] n ∈ {n | n < h n}} := by
    intro n hn
    by_cases hex : ∃ k, h^[k] n ∉ {n | n < h n}
    · exact Or.inl ⟨hn, hex⟩
    · simp only [not_exists, not_not] at hex
      exact Or.inr hex
  have hI : {n | n < h n} ∉ V := by
    intro hIV
    rcases Ultrafilter.union_mem_iff.mp (Filter.mem_of_superset hIV hIsub) with h1 | h1
    · exact hI0 h1
    · exact hIw h1
  have hDI : {n | h n < n} ∪ {n | n < h n} ∉ V := by
    intro hU
    rcases Ultrafilter.union_mem_iff.mp hU with h1 | h1
    · exact hD h1
    · exact hI h1
  rcases V.mem_or_compl_mem ({n | h n < n} ∪ {n | n < h n}) with h2 | h2
  · exact absurd h2 hDI
  · apply Filter.mem_of_superset h2
    intro n hn
    simp only [Set.mem_compl_iff, Set.mem_union, Set.mem_ofPred_eq, not_or, not_lt] at hn
    show h n = n
    omega

/-! ### Theorem 11.23: mutually reducible ultrafilters are isomorphic -/

open Classical in
/-- A member `A` of an ultrafilter, infinite, contains a member `B` of the ultrafilter whose complement in `A` is
still infinite. -/
private theorem split_infinite_mem (V : Ultrafilter ℕ) (A : Set ℕ) (hA : A ∈ V) (hAinf : A.Infinite) :
    ∃ B, B ∈ V ∧ B ⊆ A ∧ (A \ B).Infinite := by
  let e := Set.Infinite.natEmbedding A hAinf
  have hg : Function.Injective (fun i => (e i : ℕ)) := fun i j hij => e.injective (Subtype.ext hij)
  set P : Set ℕ := Set.range (fun i => (e (2 * i) : ℕ)) with hPdef
  set Q : Set ℕ := Set.range (fun i => (e (2 * i + 1) : ℕ)) with hQdef
  have hPinf : P.Infinite := Set.infinite_range_of_injective (fun i j hij => by
    have h2 := hg hij
    omega)
  have hQinf : Q.Infinite := Set.infinite_range_of_injective (fun i j hij => by
    have h2 := hg hij
    omega)
  have hPA : P ⊆ A := by
    rintro _ ⟨i, rfl⟩
    exact (e (2 * i)).2
  have hQA : Q ⊆ A := by
    rintro _ ⟨i, rfl⟩
    exact (e (2 * i + 1)).2
  have hdisj : Disjoint P Q := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have h2 := hg hj
    omega
  have hPQ : P ∪ Q ⊆ A := Set.union_subset hPA hQA
  have hcover : (P ∪ Q) ∪ (A \ (P ∪ Q)) = A := Set.union_sdiff_cancel hPQ
  have hsplit : (P ∪ Q) ∪ (A \ (P ∪ Q)) ∈ V := by
    rw [hcover]
    exact hA
  rcases Ultrafilter.union_mem_iff.mp hsplit with hPQV | hRV
  · rcases Ultrafilter.union_mem_iff.mp hPQV with hPV | hQV
    · refine ⟨P, hPV, hPA, ?_⟩
      apply Set.Infinite.mono _ hQinf
      intro x hx
      exact ⟨hQA hx, fun hxP => (Set.disjoint_left.mp hdisj) hxP hx⟩
    · refine ⟨Q, hQV, hQA, ?_⟩
      apply Set.Infinite.mono _ hPinf
      intro x hx
      exact ⟨hPA hx, fun hxQ => (Set.disjoint_left.mp hdisj) hx hxQ⟩
  · refine ⟨A \ (P ∪ Q), hRV, Set.sdiff_subset, ?_⟩
    apply Set.Infinite.mono _ hPinf
    intro x hx
    exact ⟨hPA hx, fun hc => hc.2 (Or.inl hx)⟩

open Classical in
/-- A bijection of `ω` agreeing with `f` on `B`, where `B` belongs to `V` and `f` is injective on `A ⊇ B`
with `A \ B` infinite, transports `V` to the image of `V` under `f`. -/
private theorem exists_bij_extension (V : Ultrafilter ℕ) (f : ℕ → ℕ) (A B : Set ℕ) (hB : B ∈ V)
    (hBA : B ⊆ A) (hfA : Set.InjOn f A) (hAB : (A \ B).Infinite) :
    ∃ τ : ℕ ≃ ℕ, Ultrafilter.map (⇑τ) V = Ultrafilter.map f V := by
  have hfB : Set.InjOn f B := hfA.mono hBA
  have hX : (Bᶜ).Infinite := Set.Infinite.mono (fun x (hx : x ∈ A \ B) => hx.2) hAB
  have himg : (f '' (A \ B)).Infinite := Set.Infinite.image (hfA.mono Set.sdiff_subset) hAB
  have hY : ((f '' B)ᶜ).Infinite := by
    apply Set.Infinite.mono _ himg
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hfab⟩
    have hba : b = a := hfA (hBA hb) ha.1 hfab
    exact ha.2 (hba ▸ hb)
  have := hX.to_subtype
  have := hY.to_subtype
  obtain ⟨e0⟩ : Nonempty (↥(Bᶜ) ≃ ↥((f '' B)ᶜ)) := nonempty_equiv_of_countable
  let α : B ≃ f '' B := Equiv.Set.imageOfInjOn f B hfB
  let τ : ℕ ≃ ℕ := (Equiv.Set.sumCompl B).symm.trans
    ((α.sumCongr e0).trans (Equiv.Set.sumCompl (f '' B)))
  have hτ : ∀ n ∈ B, τ n = f n := by
    intro n hn
    simp [τ, Equiv.Set.sumCompl_symm_apply_of_mem hn, α, Equiv.Set.imageOfInjOn]
  refine ⟨τ, ?_⟩
  have hev : (⇑τ) =ᶠ[(V : Filter ℕ)] f := Filter.eventuallyEq_of_mem hB hτ
  apply Ultrafilter.coe_injective
  rw [Ultrafilter.coe_map, Ultrafilter.coe_map]
  exact Filter.map_congr hev

private theorem iso_of_rk_rk (U V : Ultrafilter ℕ) (hUV : RudinKeislerLE U V)
    (hVU : RudinKeislerLE V U) : IsomorphicUltrafilters U V := by
  obtain ⟨f, hf⟩ := hUV
  obtain ⟨g, hg⟩ := hVU
  have hf' : U = Ultrafilter.map f V := hf
  have hg' : V = Ultrafilter.map g U := hg
  by_cases hfin : ∃ s : Set ℕ, s ∈ V ∧ s.Finite
  · -- principal case: V is pure, so U is pure as well
    obtain ⟨s, hs, hsf⟩ := hfin
    obtain ⟨x, -, hx⟩ := Ultrafilter.eq_pure_of_finite_mem hsf hs
    refine ⟨⇑(Equiv.swap x (f x)), (Equiv.swap x (f x)).bijective, ?_⟩
    show U = Ultrafilter.map (⇑(Equiv.swap x (f x))) V
    rw [hf', hx, Ultrafilter.map_pure, Ultrafilter.map_pure, Equiv.swap_apply_left]
  · -- every member of V is infinite
    have hinf : ∀ s ∈ V, s.Infinite := fun s hs hfs => hfin ⟨s, hs, hfs⟩
    have hV : Ultrafilter.map (g ∘ f) V = V := by
      rw [← Ultrafilter.map_map, ← hf']
      exact hg'.symm
    have hA0 := fixed_mem_of_map_eq V (g ∘ f) hV
    have hinj : Set.InjOn f {n | (g ∘ f) n = n} := by
      intro a ha b hb hab
      have ha' : (g ∘ f) a = a := ha
      have hb' : (g ∘ f) b = b := hb
      calc a = (g ∘ f) a := ha'.symm
        _ = (g ∘ f) b := by simp only [Function.comp_apply, hab]
        _ = b := hb'
    obtain ⟨B, hB, hBA, hBinf⟩ := split_infinite_mem V _ hA0 (hinf _ hA0)
    obtain ⟨τ, hτ⟩ := exists_bij_extension V f _ B hB hBA hinj hBinf
    refine ⟨⇑τ, τ.bijective, ?_⟩
    show U = Ultrafilter.map (⇑τ) V
    rw [hf']
    exact hτ.symm

/-- Halbeisen 11.S.isomorphic_iff_mutual_rk. Two ultrafilters on `ω` are isomorphic if and only if each is
Rudin–Keisler reducible to the other. -/
theorem isomorphicUltrafilters_iff_rudinKeislerLE_and_rudinKeislerLE (U V : Ultrafilter ℕ) :
    IsomorphicUltrafilters U V ↔ RudinKeislerLE U V ∧ RudinKeislerLE V U := by
  constructor
  · rintro ⟨f, hf, hUf⟩
    refine ⟨⟨f, hUf⟩, ⟨⇑(Equiv.ofBijective f hf).symm, ?_⟩⟩
    have hcomp : (Equiv.ofBijective f hf).symm ∘ f = id :=
      funext fun x => (Equiv.ofBijective f hf).symm_apply_apply x
    rw [hUf]
    unfold imageUltrafilter
    rw [Ultrafilter.map_map, hcomp, Ultrafilter.map_id]
  · rintro ⟨h1, h2⟩
    exact iso_of_rk_rk U V h1 h2

end Halbeisen
