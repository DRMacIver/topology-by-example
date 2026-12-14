/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Tactic.DeriveCountable

/-!
# A countable dispersion point space with a fixed-point-free map

The points are finite lists of words and an extra point. The map deletes the first word,
interchanging the empty list and the extra point. Basic neighbourhoods prescribe finite
pieces of the codes of successive iterates, skipping visits to the empty list. Every finite
prescription can be met by building a list backwards. This makes adjacent levels meet in
the sense that every open set meeting a positive level has closure meeting the preceding
one. Hence the space is connected, although codes separate points off the empty list.

For separable metric examples see A. Gutek, *Topology Appl.* **30** (1988), 101–105,
and J. J. Dijkstra, *Topology Appl.* **153** (2006), 2948–2951.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Function Set TopologicalSpace
open scoped Topology

namespace TopologyByExample.ListDispersion

/-- The finite lists of words, together with a point paired with the empty list. -/
inductive Space where
  | node (t : List (List ℕ))
  | extra
  deriving DecidableEq, Countable

open Space

/-- The empty list, which is the dispersion point. -/
def p : Space := node []

instance : Nontrivial Space := ⟨p, extra, by simp [p]⟩

/-- Delete the first word, alternating between the two exceptional points at the end. -/
def shift : Space → Space
  | node [] => extra
  | node (_ :: t) => node t
  | extra => p

/-- Each positive list length decreases strictly, and the terminal orbit has period two. -/
theorem shift_ne (x : Space) : shift x ≠ x := by
  match x with
  | extra | node [] => simp [shift, p]
  | node (w :: t) =>
    intro h
    have he : t = w :: t := node.inj h
    simpa using congrArg List.length he

private theorem shift_eq_extra {x : Space} (h : shift x = extra) : x = p := by
  match x with
  | extra | node (_ :: _) => simp [shift, p] at h
  | node [] => rfl

/-- The label read before the next deletion, empty at either terminal point. -/
def firstWord : Space → List ℕ
  | node (w :: _) => w
  | _ => []

/-- The first word, extended by a constant tail uniquely identifying the point. -/
noncomputable def code (x : Space) (j : ℕ) : ℕ :=
  if h : j < (firstWord x).length then (firstWord x)[j]
  else (Countable.exists_injective_nat Space).choose x

/-- Distinct constant tails distinguish any two points. -/
theorem code_injective : Injective code := by
  intro x y h
  let j := max (firstWord x).length (firstWord y).length
  have hx : ¬j < (firstWord x).length := not_lt.mpr (le_max_left _ _)
  have hy : ¬j < (firstWord y).length := not_lt.mpr (le_max_right _ _)
  apply (Countable.exists_injective_nat Space).choose_spec
  simpa [code, hx, hy] using congrFun h j

/-- A basic neighbourhood. At each of the first `m` iterates outside `p`, require the same
initial `m` digits and again a point outside `p`. -/
def window (x : Space) (m : ℕ) : Set Space :=
  {y | ∀ i < m, shift^[i] x ≠ p →
    shift^[i] y ≠ p ∧ ∀ j < m, code (shift^[i] y) j = code (shift^[i] x) j}

private theorem mem_window (x : Space) (m : ℕ) : x ∈ window x m :=
  fun _ _ hi ↦ ⟨hi, fun _ _ ↦ rfl⟩

private theorem window_anti (x : Space) {m n : ℕ} (hmn : m ≤ n) :
    window x n ⊆ window x m := by
  intro y hy i hi hx
  obtain ⟨hne, hc⟩ := hy i (hi.trans_le hmn) hx
  exact ⟨hne, fun j hj ↦ hc j (hj.trans_le hmn)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ m, window x m ⊆ U
  isOpen_univ x _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨m, hm⟩ := hU x hx.1
    obtain ⟨n, hn⟩ := hV x hx.2
    exact ⟨max m n, subset_inter ((window_anti x (le_max_left _ _)).trans hm)
      ((window_anti x (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨m, hm⟩ := hS U hu x hx
    exact ⟨m, hm.trans (subset_sUnion_of_mem hu)⟩

private theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x ∈ U, ∃ m, window x m ⊆ U := Iff.rfl

/-- Windows are open by transitivity of finite agreement. -/
theorem isOpen_window (x : Space) (m : ℕ) : IsOpen (window x m) := by
  refine isOpen_iff.mpr fun y hy ↦ ⟨m, ?_⟩
  intro z hz i hi hx
  obtain ⟨hne, hc⟩ := hy i hi hx
  obtain ⟨hne', hc'⟩ := hz i hi hne
  exact ⟨hne', fun j hj ↦ (hc' j hj).trans (hc j hj)⟩

instance : SecondCountableTopology Space := by
  let B : Space × ℕ → Set Space := fun a ↦ window a.1 a.2
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨⟨x, m⟩, rfl⟩
    exact isOpen_window x m
  · intro x U hx hU
    obtain ⟨m, hm⟩ := isOpen_iff.mp hU x hx
    exact ⟨window x m, ⟨(x, m), rfl⟩, mem_window x m, hm⟩

/-- Adding one time to the observation window proves continuity of deletion. -/
theorem continuous_shift : Continuous shift := by
  rw [continuous_def]
  intro U hU
  refine isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨m, hm⟩ := isOpen_iff.mp hU (shift x) hx
  refine ⟨m + 1, fun y hy ↦ hm ?_⟩
  intro i hi hx'
  obtain ⟨hne, hc⟩ := hy (i + 1) (Nat.succ_lt_succ hi) hx'
  exact ⟨hne, fun j hj ↦ hc j (Nat.lt_succ_of_lt hj)⟩

/-- The continuous deletion map has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty Space := by
  intro h
  obtain ⟨x, hx⟩ := h.out shift continuous_shift
  exact shift_ne x hx

private theorem isOpen_digit (j : ℕ) (P : ℕ → Prop) :
    IsOpen {x | x ≠ p ∧ P (code x j)} := by
  refine isOpen_iff.mpr fun x hx ↦ ⟨j + 1, ?_⟩
  intro y hy
  obtain ⟨hne, hc⟩ := hy 0 (Nat.succ_pos _) hx.1
  exact ⟨hne, (hc j (Nat.lt_succ_self j)).symm ▸ hx.2⟩

private theorem exists_open_of_ne_p {x y : Space} (hx : x ≠ p) (h : x ≠ y) :
    ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧ y ∉ U := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp (code_injective.ne h)
  exact ⟨_, isOpen_digit j (· = code x j), ⟨hx, rfl⟩, fun hy ↦ hj hy.2.symm⟩

instance : T1Space Space := by
  refine t1Space_iff_exists_open.mpr fun x y h ↦ ?_
  by_cases hx : x = p
  · subst x
    have hne : shift p ≠ shift y := fun he ↦ h (shift_eq_extra he.symm).symm
    obtain ⟨U, ho, hu, hv⟩ := exists_open_of_ne_p (shift_ne p) hne
    exact ⟨shift ⁻¹' U, ho.preimage continuous_shift, hu, hv⟩
  exact exists_open_of_ne_p hx h

/-- Off the empty list the digits separate any two points by a relative clopen. -/
theorem isTotallyDisconnected_compl_p : IsTotallyDisconnected ({p}ᶜ : Set Space) := by
  intro s hs hconn x hx y hy
  apply code_injective
  funext j
  by_contra h
  have hcov : s ⊆ {z | z ≠ p ∧ code z j = code x j} ∪ {z | z ≠ p ∧ code z j ≠ code x j} :=
    fun z hz ↦ (eq_or_ne (code z j) (code x j)).imp (And.intro (hs hz)) (And.intro (hs hz))
  obtain ⟨_, _, hu, hv⟩ := hconn _ _ (isOpen_digit j (· = code x j))
    (isOpen_digit j (· ≠ code x j)) hcov ⟨x, hx, hs hx, rfl⟩ ⟨y, hy, hs hy, Ne.symm h⟩
  exact hv.2 hu.2

/-- Prescribe finite words for finitely many consecutive times by prepending them to
the terminal list, in reverse order. -/
private theorem realize (n m : ℕ) (a : ℕ → Space) :
    ∃ t : List (List ℕ), shift^[n] (node t) = p ∧
      ∀ i < n, shift^[i] (node t) ≠ p ∧
        ∀ j < m, code (shift^[i] (node t)) j = code (a i) j := by
  induction n generalizing a with
  | zero => exact ⟨[], rfl, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, hc⟩ := ih (fun i ↦ a (i + 1))
    let w := List.ofFn fun j : Fin m ↦ code (a 0) j
    refine ⟨w :: t, ht, ?_⟩
    rintro (_ | i) hi
    · refine ⟨by simp [p], fun j hj ↦ ?_⟩
      simp [code, firstWord, w, hj]
    · exact hc i (Nat.lt_of_succ_lt_succ hi)

/-- From consecutive visits to `p` onwards the two orbits take turns visiting `p`. -/
private theorem alternate {x y : Space} {n : ℕ} (hx : shift^[n + 1] x = p)
    (hy : shift^[n] y = p) {i : ℕ} (hi : n ≤ i) :
    shift^[i] x = p ∨ shift^[i] y = p := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
  clear hi
  induction k using Nat.twoStepInduction with
  | zero => exact Or.inr hy
  | one => exact Or.inl hx
  | more k ih _ =>
    rw [show n + (k + 2) = 2 + (n + k) by omega]
    rw [iterate_add_apply shift 2 (n + k) x, iterate_add_apply shift 2 (n + k) y]
    exact ih.imp (fun h ↦ by rw [h]; rfl) (fun h ↦ by rw [h]; rfl)

/-- Every open set meeting the `(n+1)`-st inverse image of `p` has closure meeting the
`n`-th. We match the first `n` code prefixes, then alternate the missing tests. -/
theorem exists_mem_closure_level {U : Set Space} (hU : IsOpen U) {x : Space} (hx : x ∈ U)
    {n : ℕ} (hn : shift^[n + 1] x = p) :
    ∃ y ∈ closure U, shift^[n] y = p := by
  obtain ⟨m, hm⟩ := isOpen_iff.mp hU x hx
  obtain ⟨t, ht, hc⟩ := realize n m (fun i ↦ shift^[i] x)
  let y := node t
  refine ⟨y, mem_closure_iff.mpr ?_, ht⟩
  intro V hV hy
  obtain ⟨k, hk⟩ := isOpen_iff.mp hV y hy
  let a := fun i : ℕ ↦ if shift^[i] y = p then shift^[i] x else shift^[i] y
  obtain ⟨s, _, hs⟩ := realize (max k m) (max k m) a
  refine ⟨node s, hk ?_, hm ?_⟩
  · intro i hi hi'
    obtain ⟨hne, he⟩ := hs i (hi.trans_le (le_max_left _ _))
    refine ⟨hne, fun j hj ↦ ?_⟩
    simpa [a, hi'] using he j (hj.trans_le (le_max_left _ _))
  · intro i hi hi'
    obtain ⟨hne, he⟩ := hs i (hi.trans_le (le_max_right _ _))
    refine ⟨hne, fun j hj ↦ (he j (hj.trans_le (le_max_right _ _))).trans ?_⟩
    by_cases hy' : shift^[i] y = p
    · simp [a, hy']
    have hin : i < n := lt_of_not_ge fun h ↦ hy' ((alternate hn ht h).resolve_left hi')
    simpa [a, hy'] using (hc i hin).2 j hj

private theorem exists_shift_eq_p (x : Space) : ∃ n : ℕ, shift^[n] x = p := by
  cases x with
  | extra => exact ⟨1, rfl⟩
  | node t =>
    induction t with
    | nil => exact ⟨0, rfl⟩
    | cons w t ih =>
      obtain ⟨n, hn⟩ := ih
      exact ⟨n + 1, hn⟩

/-- Every continuous map to a Hausdorff space takes the same value at all points. -/
theorem continuous_constant {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {g : Space → Y} (hg : Continuous g) (x y : Space) : g x = g y := by
  suffices ∀ z : Space, g z = g p from (this x).trans (this y).symm
  intro z
  obtain ⟨n, hn⟩ := exists_shift_eq_p z
  induction n generalizing z with
  | zero => exact congrArg g hn
  | succ n ih =>
    by_contra h
    obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation h
    obtain ⟨w, hw, he⟩ := exists_mem_closure_level (hU.preimage hg) (x := z) hu hn
    have hw' : g w ∈ V := (ih w he).symm ▸ hv
    obtain ⟨v, hv', hu'⟩ := mem_closure_iff.mp hw _ (hV.preimage hg) hw'
    exact disjoint_left.mp hd hu' hv'

instance : StronglyConnectedSpace Space where
  apply_eq_apply f := continuous_constant f.continuous

instance : PreconnectedSpace Space :=
  preconnectedSpace_of_forall_constant fun _ hg ↦ continuous_constant hg

instance : HasDispersionPoint Space where
  exists_point := ⟨p, isTotallyDisconnected_compl_p⟩

/-- Hausdorff separation would force the identity map to be constant. -/
theorem not_t2Space : ¬T2Space Space := by
  intro h
  exact shift_ne p (continuous_constant continuous_id (shift p) p)

/-- The fibre over `p` sees every first digit. Any open neighbourhood of any member of the
fibre meets every neighbourhood of `p`, obstructing a locally finite refinement. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro h
  let U (n : ℕ) := {x | shift x ≠ p} ∪ {x | x ≠ p ∧ code x 0 = n}
  have ho (n : ℕ) : IsOpen (U n) :=
    (isClosed_singleton.isOpen_compl.preimage continuous_shift).union (isOpen_digit 0 (· = n))
  have hcov : ⋃₀ range U = univ := by
    rw [sUnion_range]
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨code x 0, ?_⟩
    by_cases hx : x = p
    · exact Or.inl (hx ▸ shift_ne p)
    exact Or.inr ⟨hx, rfl⟩
  obtain ⟨V, hVo, hV, hlf, hsub⟩ :=
    h.locallyFinite_refinement (range U) (countable_range _) (forall_mem_range.mpr ho) hcov
  have sub (v : V) : ∃ n, v.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hsub _ v.property
    exact ⟨n, hs⟩
  choose idx hidx using sub
  obtain ⟨A, hA, hfin⟩ := hlf p
  obtain ⟨n, hn⟩ := (hfin.image idx).exists_notMem
  let x := node [[n]]
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hV]; trivial)
  have he : idx ⟨v, hv⟩ = n := by
    have hd := ((hidx ⟨v, hv⟩ hx).resolve_left (fun hne ↦ hne rfl)).2
    exact hd.symm
  apply hn
  refine ⟨⟨v, hv⟩, ?_, he⟩
  obtain ⟨y, hy, hy'⟩ := exists_mem_closure_level (hVo v hv) hx (n := 0) rfl
  change y = p at hy'
  subst y
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp hy A hA
  exact ⟨z, hz', hz⟩

end TopologyByExample.ListDispersion
