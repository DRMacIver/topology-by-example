/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-!
# TBE-OP-4447: a finite poset with the fixed point property that is not unicoherent

Ward's Problem 39 of the Houston Problem Book (as catalogued) asks whether a finite partially
ordered set with the fixed point property, in its `T₀` Alexandrov topology (closed sets are the
down-sets, continuous self-maps are the order-preserving maps), must be unicoherent: whenever
`X = A ∪ B` with `A` and `B` closed and connected, must `A ∩ B` be connected? The answer is no.

The example has seventeen points: six points `v₀, …, v₅`, six points `e₀, …, e₅` with `e_i` above
`v_i` and `v_{i+1}` (indices modulo `6`), so that these twelve points form a subdivided hexagon,
and five maximal points `t₀, …, t₄` whose lower covers are `e₀, e₁`; `e₁, e₂`; `e₂, e₃, e₄`;
`e₃, e₄, e₅`; and `e₅, e₀`. Here `v_i` has code `i`, `e_i` has code `6 + i` and `t_j` has code
`12 + j`. The down-sets `A = ↓{t₄, t₀, t₁}` and `B = ↓{t₂, t₃}` are connected and cover the
poset, while `A ∩ B = {v₂, e₂, v₃} ∪ {v₅, e₅, v₀}` is the union of two pieces with no comparable
pair between them, so it is not connected.

The fixed point property is proved by a search evaluated in the kernel (`decide +kernel`): each
point carries a set of allowed values, coded as a bit mask and initially every point other than
itself; the sets are repeatedly shrunk by arc consistency for the order (a value of `y` survives
only if every point above, respectively below, `y` still allows a value above, respectively
below, it), and the search branches on the values of the first point whose set is not a
singleton. Every branch ends with an empty set; in an outside run of the same algorithm the
search visits twelve nodes, and the kernel check takes a few seconds.
`search_sound` proves that a `true` answer rules out every fixed-point-free monotone self-map.
Connectedness of `A` and `B` is proved from walks through all their points along comparable
pairs; `A ∩ B` is separated by the up-sets of its two pieces.

The example was found by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem. It was verified independently by a separate program (which also counted the
`40,543,579` monotone self-maps and found no fixed-point-free one by exhaustive backtracking) and
by the Lean kernel through this file. We searched for, and did not find, a literature source for
the answer. Not claimed as new; the minimality of the example is not claimed; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4447

/-! ### A propagation search for fixed-point-free monotone maps -/

/-- `bigOr m d k` is the bitwise union of the masks `m b` over the bits `b < k` set in `d`. -/
def bigOr (m : ℕ → ℕ) (d : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => if d.testBit k then bigOr m d k ||| m k else bigOr m d k

/-- A bit `a` of `m b`, for a bit `b < k` of `d`, is a bit of `bigOr m d k`. -/
theorem testBit_bigOr (m : ℕ → ℕ) (d a b : ℕ) (hd : d.testBit b = true)
    (ha : (m b).testBit a = true) : ∀ k, b < k → (bigOr m d k).testBit a = true
  | 0, h => absurd h (Nat.not_lt_zero _)
  | k + 1, h => by
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with h | rfl
    · have ih := testBit_bigOr m d a b hd ha k h
      simp only [bigOr]
      split
      · simp [Nat.testBit_or, ih]
      · exact ih
    · simp [bigOr, hd, Nat.testBit_or, ha]

/-- Revision of the mask `acc` of allowed values of the point `y` against the points `z < k`:
for `z` above `y` keep only the bits of `Ud.getD z 0`, and for `z` below `y` keep only the bits
of `Uu.getD z 0`. The order is given by `up`: `x ≤ y` when bit `y` of `up x` is set. -/
def reviseAux (up : ℕ → ℕ) (Ud Uu : List ℕ) (y : ℕ) : ℕ → ℕ → ℕ
  | 0, acc => acc
  | k + 1, acc =>
    let acc := if (up y).testBit k then acc &&& Ud.getD k 0 else acc
    let acc := if (up k).testBit y then acc &&& Uu.getD k 0 else acc
    reviseAux up Ud Uu y k acc

/-- One round of arc consistency on the masks `D` of allowed values of the points `0, …, n - 1`:
a value of `y` survives when every point above `y` allows a value above it and every point below
`y` allows a value below it. `dn b` is the mask of points below `b`. -/
def round (n : ℕ) (up dn : ℕ → ℕ) (D : List ℕ) : List ℕ :=
  let Ud := (List.range n).map fun z => bigOr dn (D.getD z 0) n
  let Uu := (List.range n).map fun z => bigOr up (D.getD z 0) n
  (List.range n).map fun y => reviseAux up Ud Uu y n (D.getD y 0)

/-- At most `r` rounds of arc consistency, stopping early at a fixed point. -/
def propagate (n : ℕ) (up dn : ℕ → ℕ) : ℕ → List ℕ → List ℕ
  | 0, D => D
  | r + 1, D =>
    let D' := round n up dn D
    if D' == D then D else propagate n up dn r D'

/-- The search: propagate, answer `true` if some point has no allowed value left, and otherwise
branch on the values of the first point with at least two allowed values. It answers `false` when
it finds a candidate map (all masks singletons) or runs out of fuel. -/
def search (n : ℕ) (up dn : ℕ → ℕ) (r : ℕ) : ℕ → List ℕ → Bool
  | 0, _ => false
  | fuel + 1, D =>
    let D := propagate n up dn r D
    (List.range n).any (fun x => D.getD x 0 == 0) ||
      match (List.range n).find? (fun x => D.getD x 0 &&& (D.getD x 0 - 1) != 0) with
      | none => false
      | some x => (List.range n).all fun v =>
          !(D.getD x 0).testBit v || search n up dn r fuel (D.set x (1 <<< v))

/-- Reading off an entry of a list built from `List.range`. -/
theorem getD_map_range {g : ℕ → ℕ} {n x : ℕ} (hx : x < n) :
    ((List.range n).map g).getD x 0 = g x := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hx]

section Soundness

variable {n : ℕ} {up dn : ℕ → ℕ} {f : ℕ → ℕ}

/-- The masks `D` allow the values of `f` on the points `0, …, n - 1`. -/
def Allows (n : ℕ) (f : ℕ → ℕ) (D : List ℕ) : Prop :=
  ∀ x < n, (D.getD x 0).testBit (f x) = true

/-- Revision keeps the value `f y` when the unions `Ud` and `Uu` contain it where relevant. -/
theorem reviseAux_testBit {Ud Uu : List ℕ} {y : ℕ}
    (hUd : ∀ z < n, (up y).testBit z = true → (Ud.getD z 0).testBit (f y) = true)
    (hUu : ∀ z < n, (up z).testBit y = true → (Uu.getD z 0).testBit (f y) = true) :
    ∀ k ≤ n, ∀ acc : ℕ, acc.testBit (f y) = true →
      (reviseAux up Ud Uu y k acc).testBit (f y) = true
  | 0, _, _, h => h
  | k + 1, hk, acc, h => by
    have hk' : k < n := hk
    refine reviseAux_testBit hUd hUu k (Nat.le_of_lt hk') _ ?_
    have h1 : (if (up y).testBit k then acc &&& Ud.getD k 0 else acc).testBit (f y) = true := by
      split
      · next hy => rw [Nat.testBit_and, h, hUd k hk' hy]; rfl
      · exact h
    split
    · next hy => rw [Nat.testBit_and, h1, hUu k hk' hy]; rfl
    · exact h1

/-- Fixing the value of a point to the value of `f` keeps the values of `f`. -/
theorem allows_set {D : List ℕ} (hD : Allows n f D) {x : ℕ} :
    Allows n f (D.set x (1 <<< f x)) := by
  intro x' hx'
  have h := hD x' hx'
  rw [List.getD_eq_getElem?_getD] at h ⊢
  rw [List.getElem?_set]
  split_ifs with h1 h2
  · subst h1
    simp [Nat.one_shiftLeft, Nat.testBit_two_pow_self]
  · subst h1
    rw [List.getElem?_eq_none (by omega)] at h
    simp at h
  · exact h

variable (hf : ∀ x < n, f x < n)
  (hmono : ∀ x < n, ∀ y < n, (up x).testBit y = true → (up (f x)).testBit (f y) = true)
  (hdn : ∀ a < n, ∀ b < n, (up a).testBit b = true → (dn b).testBit a = true)
include hf hmono hdn

/-- A round of arc consistency keeps the values of a monotone map. -/
theorem allows_round {D : List ℕ} (hD : Allows n f D) : Allows n f (round n up dn D) := by
  intro y hy
  simp only [round, getD_map_range hy]
  refine reviseAux_testBit (fun z hz h => ?_) (fun z hz h => ?_) n le_rfl _ (hD y hy)
  · rw [getD_map_range hz]
    exact testBit_bigOr dn _ _ _ (hD z hz) (hdn _ (hf y hy) _ (hf z hz) (hmono y hy z hz h)) n
      (hf z hz)
  · rw [getD_map_range hz]
    exact testBit_bigOr up _ _ _ (hD z hz) (hmono z hz y hy h) n (hf z hz)

/-- Propagation keeps the values of a monotone map. -/
theorem allows_propagate : ∀ (r : ℕ) {D : List ℕ}, Allows n f D →
    Allows n f (propagate n up dn r D)
  | 0, _, hD => hD
  | r + 1, D, hD => by
    simp only [propagate]
    split
    · exact hD
    · exact allows_propagate r (allows_round hf hmono hdn hD)

/-- Soundness of the search: a `true` answer leaves no room for a monotone map allowed by the
masks. -/
theorem search_sound (r : ℕ) : ∀ (fuel : ℕ) (D : List ℕ), search n up dn r fuel D = true →
    Allows n f D → False
  | 0, _, h, _ => by simp [search] at h
  | fuel + 1, D, h, hD => by
    have hP := allows_propagate hf hmono hdn r hD
    simp only [search, Bool.or_eq_true, List.any_eq_true, beq_iff_eq] at h
    rcases h with ⟨x, hx, h0⟩ | h
    · have := hP x (List.mem_range.mp hx)
      rw [h0] at this
      simp at this
    · split at h
      · exact absurd h (by decide)
      · next x hfind =>
        have hx : x < n := List.mem_range.mp (List.mem_of_find?_eq_some hfind)
        have hv := List.all_eq_true.mp h (f x) (List.mem_range.mpr (hf x hx))
        rw [hP x hx] at hv
        exact search_sound r fuel _ (by simpa using hv) (allows_set hP)

/-- If the search answers `true` from masks allowing every value other than the point itself,
then every monotone self-map of `0, …, n - 1` has a fixed point. -/
theorem exists_fixed_of_search (D₀ : List ℕ)
    (hinit : ∀ x < n, ∀ v < n, v ≠ x → (D₀.getD x 0).testBit v = true) (r fuel : ℕ)
    (h : search n up dn r fuel D₀ = true) : ∃ x < n, f x = x := by
  by_contra hne
  exact search_sound hf hmono hdn r fuel D₀ h fun x hx =>
    hinit x hx _ (hf x hx) fun hx' => hne ⟨x, hx, hx'⟩

end Soundness

/-! ### Connectedness in the Alexandrov topology -/

/-- A property that agrees at the two ends of each step of a walk is constant along the walk. -/
theorem iff_of_isChain {X : Type*} (R : X → X → Prop) (P : X → Prop) :
    ∀ (a : X) (l : List X), (a :: l).IsChain R →
      (∀ x ∈ a :: l, ∀ y ∈ a :: l, R x y → (P x ↔ P y)) → ∀ x ∈ a :: l, (P x ↔ P a)
  | a, [], _, _, x, hx => by
    rw [List.mem_singleton.mp hx]
  | a, b :: t, hc, hR, x, hx => by
    rw [List.isChain_cons_cons] at hc
    have hba : P b ↔ P a :=
      (hR a List.mem_cons_self b (List.mem_cons_of_mem _ List.mem_cons_self) hc.1).symm
    have ih := iff_of_isChain R P b t hc.2
      (fun x hx y hy => hR x (List.mem_cons_of_mem _ hx) y (List.mem_cons_of_mem _ hy))
    rcases List.mem_cons.mp hx with rfl | hx
    · exact Iff.rfl
    · exact (ih x hx).trans hba

/-- A subset of a poset is preconnected in the Alexandrov topology when a walk along comparable
pairs passes through all its points and stays inside it. -/
theorem isPreconnected_of_walk {X : Type*} [PartialOrder X] (S : Set X) (l : List X)
    (hl : ∀ x ∈ S, x ∈ l) (hlS : ∀ x ∈ l, x ∈ S)
    (hc : l.IsChain fun a b => a ≤ b ∨ b ≤ a) :
    @IsPreconnected X (posetUpperSetTopology X) S := by
  intro u v hu hv hsub ⟨a, haS, hau⟩ ⟨b, hbS, hbv⟩
  have hu' : ∀ x ∈ u, ∀ y : X, x ≤ y → y ∈ u := hu
  have hv' : ∀ x ∈ v, ∀ y : X, x ≤ y → y ∈ v := hv
  by_contra hne
  have step : ∀ x ∈ S, ∀ y ∈ S, (x ≤ y ∨ y ≤ x) → x ∈ u → y ∈ u := by
    intro x hx y hy hxy hxu
    by_contra hyu
    have hyv : y ∈ v := (hsub hy).resolve_left hyu
    rcases hxy with h | h
    · exact hyu (hu' x hxu y h)
    · exact hne ⟨x, hx, hxu, hv' y hyv x h⟩
  obtain ⟨c, t, rfl⟩ : ∃ c t, l = c :: t := by
    cases l with
    | nil => exact absurd (hl a haS) List.not_mem_nil
    | cons c t => exact ⟨c, t, rfl⟩
  have hconst := iff_of_isChain _ (· ∈ u) c t hc fun x hx y hy hxy =>
    ⟨step x (hlS x hx) y (hlS y hy) hxy, step y (hlS y hy) x (hlS x hx) hxy.symm⟩
  have hbu : b ∈ u := (hconst b (hl b hbS)).mpr ((hconst a (hl a haS)).mp hau)
  exact hne ⟨b, hbS, hbu, hbv⟩

/-- A continuous self-map for the Alexandrov topology is monotone. -/
theorem monotone_of_continuous {X : Type*} [PartialOrder X] (f : X → X)
    (hf : @Continuous X X (posetUpperSetTopology X) (posetUpperSetTopology X) f) :
    Monotone f := by
  intro a b hab
  have hU : @IsOpen X (posetUpperSetTopology X) {z | f a ≤ z} := fun _ hx _ hxy => le_trans hx hxy
  have h : ∀ x ∈ f ⁻¹' {z | f a ≤ z}, ∀ y : X, x ≤ y → y ∈ f ⁻¹' {z | f a ≤ z} :=
    @Continuous.isOpen_preimage X X (posetUpperSetTopology X) (posetUpperSetTopology X) f hf _ hU
  exact h a le_rfl b hab

/-- A down-set is closed in the Alexandrov topology. -/
theorem isClosed_of_downClosed {X : Type*} [PartialOrder X] (S : Set X)
    (hS : ∀ x ∈ S, ∀ y : X, y ≤ x → y ∈ S) : @IsClosed X (posetUpperSetTopology X) S :=
  @IsClosed.mk X (posetUpperSetTopology X) S fun x hx y hxy hy => hx (hS y hy x hxy)

/-! ### The seventeen-point poset -/

/-- The masks of the up-sets of the seventeen points: bit `b` of entry `a` is set when `a ≤ b`. -/
def upTable : List ℕ :=
  [104513, 78018, 29060, 58120, 50704, 117792, 69696, 12416, 24832, 49664, 50176, 100352, 4096,
    8192, 16384, 32768, 65536]

/-- The masks of the down-sets of the seventeen points: bit `a` of entry `b` is set when
`a ≤ b`. -/
def dnTable : List ℕ :=
  [1, 2, 4, 8, 16, 32, 67, 134, 268, 536, 1072, 2081, 4295, 8590, 18236, 36409, 67683]

/-- The up-set mask of a code. -/
def upM (a : ℕ) : ℕ := upTable.getD a 0

/-- The down-set mask of a code. -/
def dnM (a : ℕ) : ℕ := dnTable.getD a 0

/-- The order of the poset on codes. -/
def leB (a b : ℕ) : Bool := (upM a).testBit b

/-- The covering pairs `(a, b)`, `a` covered by `b`: `v_i < e_i`, `v_{i+1} < e_i`, and the lower
covers of `t₀, …, t₄`. -/
def coverPairs : List (ℕ × ℕ) :=
  [(0, 6), (1, 6), (1, 7), (2, 7), (2, 8), (3, 8), (3, 9), (4, 9), (4, 10), (5, 10), (5, 11),
    (0, 11), (6, 12), (7, 12), (7, 13), (8, 13), (8, 14), (9, 14), (10, 14), (9, 15), (10, 15),
    (11, 15), (11, 16), (6, 16)]

/-- The order is the one generated by `coverPairs` (chains have length at most two). -/
theorem leB_iff_covers : ∀ a b : Fin 17, leB a.val b.val = true ↔
    (a = b ∨ (a.val, b.val) ∈ coverPairs ∨
      ∃ c : Fin 17, (a.val, c.val) ∈ coverPairs ∧ (c.val, b.val) ∈ coverPairs) := by
  decide

/-- `leB` is reflexive on the points of the poset. -/
theorem leB_refl : ∀ a : Fin 17, leB a.val a.val = true := by decide

/-- `leB` is transitive on the points of the poset. -/
theorem leB_trans : ∀ a b c : Fin 17,
    leB a.val b.val = true → leB b.val c.val = true → leB a.val c.val = true := by
  decide

/-- `leB` is antisymmetric on the points of the poset. -/
theorem leB_antisymm : ∀ a b : Fin 17, leB a.val b.val = true → leB b.val a.val = true → a = b := by
  decide

/-- `dnM` is the transpose of `upM`. -/
theorem dnM_spec : ∀ a b : Fin 17, leB a.val b.val = true → (dnM b.val).testBit a.val = true := by
  decide

/-- The seventeen-point poset. -/
def W : Type := Fin 17

/-- The point of `Fin 17` underlying a point of `W`. -/
def toFin (x : W) : Fin 17 := x

/-- The point of `W` with a given code. -/
def pt (k : Fin 17) : W := k

/-- The code of a point of `W`. -/
def code (x : W) : ℕ := (toFin x).val

instance : DecidableEq W := inferInstanceAs (DecidableEq (Fin 17))

instance : Fintype W := inferInstanceAs (Fintype (Fin 17))

instance : PartialOrder W where
  le a b := leB (code a) (code b) = true
  le_refl a := leB_refl (toFin a)
  le_trans a b c := leB_trans (toFin a) (toFin b) (toFin c)
  le_antisymm a b := leB_antisymm (toFin a) (toFin b)

instance : DecidableRel (α := W) (· ≤ ·) := fun a b =>
  inferInstanceAs (Decidable (leB (code a) (code b) = true))

/-- The initial masks: every point allows every value except itself. -/
def initMasks : List ℕ := (List.range 17).map fun x => 2 ^ 17 - 1 - 2 ^ x

/-- The initial masks allow every value other than the point itself. -/
theorem initMasks_spec : ∀ x v : Fin 17, v ≠ x → (initMasks.getD x.val 0).testBit v.val = true := by
  decide

/-- The search closes every branch: no fixed-point-free monotone self-map exists. -/
theorem check : search 17 upM dnM 30 18 initMasks = true := by decide +kernel

/-- The seventeen-point poset has the fixed point property for monotone self-maps. -/
theorem exists_fixed (f : W → W) (hf : Monotone f) : ∃ x, f x = x := by
  let F : ℕ → ℕ := fun k => if h : k < 17 then code (f (pt ⟨k, h⟩)) else 0
  have hF : ∀ k (h : k < 17), F k = code (f (pt ⟨k, h⟩)) := fun k h => by
    simp only [F, h, ↓reduceDIte]
  obtain ⟨k, hk, hfix⟩ := exists_fixed_of_search (n := 17) (up := upM) (dn := dnM) (f := F)
    (fun x hx => by rw [hF x hx]; exact (toFin _).isLt)
    (fun x hx y hy hxy => by
      rw [hF x hx, hF y hy]
      exact hf (a := (pt ⟨x, hx⟩)) (b := (pt ⟨y, hy⟩)) hxy)
    (fun a ha b hb h => dnM_spec ⟨a, ha⟩ ⟨b, hb⟩ h)
    initMasks (fun x hx v hv hvx => initMasks_spec ⟨x, hx⟩ ⟨v, hv⟩ fun h => hvx (by
      simpa using congrArg Fin.val h)) 30 18 check
  rw [hF k hk] at hfix
  exact ⟨(pt ⟨k, hk⟩), Fin.ext hfix⟩

/-- The seventeen-point poset has the fixed point property in its Alexandrov topology. -/
theorem hasFixedPointProperty : @HasFixedPointProperty W (posetUpperSetTopology W) :=
  fun f hf => exists_fixed f (monotone_of_continuous f hf)

/-- The codes of `A = ↓{t₄, t₀, t₁}`. -/
def listA : List ℕ := [0, 1, 2, 3, 5, 6, 7, 8, 11, 12, 13, 16]

/-- The codes of `B = ↓{t₂, t₃}`. -/
def listB : List ℕ := [0, 2, 3, 4, 5, 8, 9, 10, 11, 14, 15]

/-- The down-set `A = ↓{t₄, t₀, t₁}`. -/
abbrev setA : Set W := {x | code x ∈ listA}

/-- The down-set `B = ↓{t₂, t₃}`. -/
abbrev setB : Set W := {x | code x ∈ listB}

/-- The up-set of the piece `{v₂, e₂, v₃}` of `A ∩ B`. -/
abbrev setU : Set W := {x | code x ∈ [2, 3, 7, 8, 9, 12, 13, 14, 15]}

/-- The up-set of the piece `{v₅, e₅, v₀}` of `A ∩ B`. -/
abbrev setV : Set W := {x | code x ∈ [0, 5, 6, 10, 11, 12, 14, 15, 16]}

/-- `A` is the down-set of `t₄, t₀, t₁`. -/
theorem setA_eq : ∀ x : W, x ∈ setA ↔ (x ≤ (pt 16) ∨ x ≤ (pt 12) ∨
    x ≤ (pt 13)) := by
  decide

/-- `B` is the down-set of `t₂, t₃`. -/
theorem setB_eq : ∀ x : W, x ∈ setB ↔ (x ≤ (pt 14) ∨ x ≤ (pt 15)) := by
  decide

/-- `A` is a down-set. -/
theorem setA_downClosed : ∀ x ∈ setA, ∀ y : W, y ≤ x → y ∈ setA := by decide

/-- `B` is a down-set. -/
theorem setB_downClosed : ∀ x ∈ setB, ∀ y : W, y ≤ x → y ∈ setB := by decide

/-- `A` and `B` cover the poset. -/
theorem setA_union_setB : setA ∪ setB = univ :=
  eq_univ_of_forall (by decide : ∀ x : W, x ∈ setA ∪ setB)

/-- A walk along comparable pairs through all the points of `A`. -/
def walkA : List W := [5, 11, 0, 6, 1, 7, 2, 8, 3, 8, 13, 7, 12, 6, 16].map pt

/-- A walk along comparable pairs through all the points of `B`. -/
def walkB : List W := [2, 8, 3, 9, 4, 10, 5, 11, 0, 11, 15, 9, 14].map pt

/-- `A` is connected. -/
theorem isConnected_setA : @IsConnected W (posetUpperSetTopology W) setA :=
  ⟨⟨(pt 0), by decide⟩, isPreconnected_of_walk setA walkA (by decide) (by decide)
    (by decide)⟩

/-- `B` is connected. -/
theorem isConnected_setB : @IsConnected W (posetUpperSetTopology W) setB :=
  ⟨⟨(pt 0), by decide⟩, isPreconnected_of_walk setB walkB (by decide) (by decide)
    (by decide)⟩

/-- `A ∩ B` is not connected: the up-sets of its two pieces separate it. -/
theorem not_isConnected_inter : ¬ @IsConnected W (posetUpperSetTopology W) (setA ∩ setB) := by
  intro h
  have hU : @IsOpen W (posetUpperSetTopology W) setU :=
    (by decide : ∀ x ∈ setU, ∀ y : W, x ≤ y → y ∈ setU)
  have hV : @IsOpen W (posetUpperSetTopology W) setV :=
    (by decide : ∀ x ∈ setV, ∀ y : W, x ≤ y → y ∈ setV)
  obtain ⟨x, hx, hxU, hxV⟩ := h.2 setU setV hU hV
    (fun x hx => (by decide : ∀ x : W, x ∈ setA ∩ setB → x ∈ setU ∪ setV) x hx)
    ⟨(pt 2), by decide, by decide⟩ ⟨(pt 5), by decide, by decide⟩
  exact (by decide : ∀ x : W, x ∈ setA ∩ setB → x ∈ setU → x ∉ setV) x hx hxU hxV

/-- TBE-OP-4447 (Ward, Houston Problem 39) has a negative answer: a seventeen-point poset has the
fixed point property in its Alexandrov topology but is the union of two connected closed sets
whose intersection is not connected. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.HoustonAndNadlerContinua.WardFinitePosetFppImpliesUnicoherent
    := by
  intro h
  exact not_isConnected_inter (h W (Finite.of_fintype W) hasFixedPointProperty setA setB
    (isClosed_of_downClosed setA setA_downClosed) isConnected_setA
    (isClosed_of_downClosed setB setB_downClosed) isConnected_setB setA_union_setB)

end TopologyByExample.OpenProblems.Solutions.TbeOp4447
