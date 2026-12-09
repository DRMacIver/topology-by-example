/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageData
public import TopologyByExample.Theorems.BernsteinRecursion

/-!
# Constructing the data of Wage's example

We construct a `WageData` by a transfinite recursion of length continuum. A countable
`rho`-dense set `D` is fixed first. The obligations are enumerated in order type `𝔠`:

* each uncountable `rho`-closed set, repeated continuum many times, asks for one point;
* each closed subset of `(ℕ → Bool)ⁿ` which is not `n`-countable asks for an `n`-tuple;
* each splitting of `D` whose halves have uncountably many common `rho`-closure points asks
  for one such common closure point.

At each stage a tuple is chosen in the prescribed set with no coordinate in `D` and no
coordinate among the earlier choices; this is possible since fewer than continuum many points
have been used. The set `A` consists of `D` and the points chosen for obligations of the first
and third kinds; the tuples chosen for the second kind lie outside `A`. Each point of `A \ D`
gets a sequence in `D` converging to it, alternating between the two halves of the splitting
it was chosen for (if any).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BernsteinRecursion (Index cardinal_index cardinal_initial)

namespace TopologyByExample.Dimension.Wage

/-! ### Fresh tuples -/

section Fresh

variable {X : Type} (n : Index → ℕ) (S : ∀ a, Set (Fin (n a) → X)) (D : Set X)
  (hS : ∀ a (Z : Set X), #Z < 𝔠 → ∃ p ∈ S a, ∀ i, p i ∉ Z) (hD : D.Countable)

include hS hD in
/-- One stage of the recursion: a tuple in the prescribed set avoiding `D` and all coordinates
of the earlier tuples. -/
theorem exists_fresh_stage (a : Index) (old : ∀ b, b < a → Fin (n b) → X) :
    ∃ p ∈ S a, (∀ i, p i ∉ D) ∧ ∀ b (hb : b < a) i j, p i ≠ old b hb j := by
  let Z : Set X := D ∪ ⋃ b : Iio a, range (old b.val b.property)
  have hfin : (⨆ b : Iio a, #(range (old b.val b.property))) ≤ ℵ₀ :=
    ciSup_le' fun b => (lt_aleph0_of_finite _).le
  have hZ : #Z < 𝔠 := by
    have := hD.to_subtype
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum ?_ ?_)
    · exact mk_le_aleph0.trans_lt aleph0_lt_continuum
    · exact (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum (cardinal_initial a)
        (hfin.trans_lt aleph0_lt_continuum))
  obtain ⟨p, hp, hpZ⟩ := hS a Z hZ
  refine ⟨p, hp, fun i h => hpZ i (Or.inl h), fun b hb i j h => hpZ i (Or.inr ?_)⟩
  exact mem_iUnion.mpr ⟨⟨b, hb⟩, j, h.symm⟩

/-- The tuples chosen by the recursion. -/
noncomputable def freshTuples : ∀ a, Fin (n a) → X :=
  wellFounded_lt.fix (C := fun a => Fin (n a) → X)
    fun a old => (exists_fresh_stage n S D hS hD a old).choose

/-- The chosen tuples lie in the prescribed sets, avoid `D`, and avoid earlier tuples. -/
theorem freshTuples_spec (a : Index) :
    freshTuples n S D hS hD a ∈ S a ∧ (∀ i, freshTuples n S D hS hD a i ∉ D) ∧
      ∀ b < a, ∀ i j, freshTuples n S D hS hD a i ≠ freshTuples n S D hS hD b j := by
  rw [freshTuples, WellFounded.fix_eq]
  exact (exists_fresh_stage n S D hS hD a _).choose_spec

/-- Distinct stages have no coordinate in common. -/
theorem eq_of_freshTuples_eq {a b : Index} {i j}
    (h : freshTuples n S D hS hD a i = freshTuples n S D hS hD b j) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · exact absurd h.symm ((freshTuples_spec n S D hS hD b).2.2 a hab j i)
  · exact hab
  · exact absurd h ((freshTuples_spec n S D hS hD a).2.2 b hab i j)

end Fresh

/-! ### Counting closed sets -/

/-- A second-countable space has at most continuum many closed sets. -/
theorem mk_isClosed_le {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] :
    #{F : Set Y // IsClosed F} ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis Y
  have : Countable B := hBc.to_subtype
  let code : {F : Set Y // IsClosed F} → Set B := fun F => {b | (b : Set Y) ⊆ F.valᶜ}
  have hi : Function.Injective code := by
    intro F G he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff F.property.isOpen_compl G.property.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #{F : Set Y // IsClosed F} ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-! ### The dense set and the obligations -/

/-- The graph topology is second countable. -/
theorem secondCountable_rho : @SecondCountableTopology (ℕ → Bool) rho :=
  polishSpace_rho.toSecondCountableTopology

/-- The graph topology is separable. -/
theorem exists_countable_dense_rho :
    ∃ s : Set (ℕ → Bool), s.Countable ∧ @Dense _ rho s :=
  @exists_countable_dense _ rho
    (@SecondCountableTopology.to_separableSpace _ rho secondCountable_rho)

/-- A countable `rho`-dense set. -/
noncomputable def denseSet : Set (ℕ → Bool) := exists_countable_dense_rho.choose

/-- The dense set is countable. -/
theorem denseSet_countable : denseSet.Countable := exists_countable_dense_rho.choose_spec.1

/-- The dense set is `rho`-dense. -/
theorem mem_closure_denseSet (x : ℕ → Bool) : x ∈ closure[rho] denseSet :=
  exists_countable_dense_rho.choose_spec.2 x

/-- Uncountable `rho`-closed sets. -/
abbrev BigClosed := {F : Set (ℕ → Bool) // IsClosed[rho] F ∧ ¬ F.Countable}

/-- Closed subsets of the finite powers of the Cantor space which are not `n`-countable. -/
abbrev BigTuples := Σ n : ℕ, {K : Set (Fin n → ℕ → Bool) // IsClosed K ∧ ¬ IsNCountable K}

/-- Splittings of `denseSet` whose halves have uncountably many common closure points. -/
abbrev BigSplit := {E : Set (ℕ → Bool) // E ⊆ denseSet ∧
  ¬ (closure[rho] E ∩ closure[rho] (denseSet \ E)).Countable}

/-- The obligations of the recursion. -/
abbrev Obl := (BigClosed × Index) ⊕ BigTuples ⊕ BigSplit

/-- The length of the tuple asked for by an obligation. -/
def Obl.dim : Obl → ℕ
  | .inl _ => 1
  | .inr (.inl K) => K.fst
  | .inr (.inr _) => 1

/-- The set in which an obligation asks for a tuple. -/
def Obl.target : (o : Obl) → Set (Fin o.dim → ℕ → Bool)
  | .inl F => {p | p ⟨0, zero_lt_one⟩ ∈ F.fst.val}
  | .inr (.inl K) => K.snd.val
  | .inr (.inr E) => {p | p ⟨0, zero_lt_one⟩ ∈
      closure[rho] E.val ∩ closure[rho] (denseSet \ E.val)}

/-- The obligations whose chosen point is put into `A`. -/
def Obl.IsPoint : Obl → Prop
  | .inr (.inl _) => False
  | _ => True

/-- The Cantor space is uncountable. -/
theorem not_countable_univ : ¬ (univ : Set (ℕ → Bool)).Countable := by
  intro h
  have := countable_univ_iff.mp h
  have := (mk_le_aleph0 (α := ℕ → Bool)).trans_lt aleph0_lt_continuum
  rw [mk_nat_bool] at this
  exact this.false

/-- The whole space, as an uncountable `rho`-closed set. -/
def bigUniv : BigClosed := ⟨univ, @isClosed_univ _ rho, not_countable_univ⟩

/-- There are continuum many obligations. -/
theorem mk_obl : #Obl = 𝔠 := by
  apply le_antisymm
  · have h1 : #(BigClosed × Index) ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, cardinal_index]
      have : #BigClosed ≤ 𝔠 :=
        (mk_le_of_injective (f := fun F : BigClosed =>
          (⟨F.val, F.property.1⟩ : {F : Set (ℕ → Bool) // IsClosed[rho] F}))
          fun F G h => Subtype.ext (by have := congrArg Subtype.val h; exact this)).trans
          (@mk_isClosed_le _ rho secondCountable_rho)
      exact (mul_le_mul_left this _).trans continuum_mul_self.le
    have h2 : #BigTuples ≤ 𝔠 := by
      rw [mk_sigma]
      refine (sum_le_sum _ (fun _ => 𝔠) fun m => ?_).trans ?_
      · exact (mk_le_of_injective (f := fun K : {K : Set (Fin m → ℕ → Bool) //
          IsClosed K ∧ ¬ IsNCountable K} => (⟨K.val, K.property.1⟩ :
            {K : Set (Fin m → ℕ → Bool) // IsClosed K}))
          fun F G h => Subtype.ext (by have := congrArg Subtype.val h; exact this)).trans
          mk_isClosed_le
      · rw [sum_const, lift_id, lift_id, mk_nat, aleph0_mul_continuum]
    have h3 : #BigSplit ≤ 𝔠 := by
      have := denseSet_countable.to_subtype
      let code : BigSplit → Set denseSet := fun E => {d | d.val ∈ E.val}
      have hi : Function.Injective code := by
        intro E F he
        apply Subtype.ext
        ext x
        constructor
        · intro hx
          have : (⟨x, E.property.1 hx⟩ : denseSet) ∈ code F := he ▸ hx
          exact this
        · intro hx
          have : (⟨x, F.property.1 hx⟩ : denseSet) ∈ code E := he ▸ hx
          exact this
      calc
        #BigSplit ≤ #(Set denseSet) := mk_le_of_injective hi
        _ = 2 ^ #denseSet := mk_set
        _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
        _ = 𝔠 := two_power_aleph0
    rw [mk_sum, mk_sum, lift_id, lift_id, lift_id, lift_id]
    calc
      _ ≤ 𝔠 + (𝔠 + 𝔠) := add_le_add h1 (add_le_add h2 h3)
      _ = 𝔠 := by rw [continuum_add_self, continuum_add_self]
  · rw [← cardinal_index]
    refine mk_le_of_injective (f := fun k : Index => (.inl (bigUniv, k) : Obl)) ?_
    intro k l h
    simpa using h

/-- A continuum-length enumeration of the obligations. -/
noncomputable def enum : Index ≃ Obl :=
  (Cardinal.eq.mp (cardinal_index.trans mk_obl.symm)).some

/-- Each obligation's target meets the complement of every set of fewer than continuum
points in a tuple whose coordinates avoid that set. -/
theorem obl_big (o : Obl) (Z : Set (ℕ → Bool)) (hZ : #Z < 𝔠) :
    ∃ p ∈ o.target, ∀ i, p i ∉ Z := by
  rcases o with ⟨F, k⟩ | ⟨m, K⟩ | E
  · obtain ⟨x, hx, hxZ⟩ := @exists_mem_notMem_of_not_countable _ rho polishSpace_rho F.val
      F.property.1 F.property.2 Z hZ
    exact ⟨fun _ => x, hx, fun _ => hxZ⟩
  · have : PolishSpace (ℕ → Bool) := { }
    exact exists_mem_forall_notMem_of_not_isNCountable K.property.1 K.property.2 hZ
  · have hc : IsClosed[rho] (closure[rho] E.val ∩ closure[rho] (denseSet \ E.val)) :=
      letI : TopologicalSpace (ℕ → Bool) := rho
      isClosed_closure.inter isClosed_closure
    obtain ⟨x, hx, hxZ⟩ := @exists_mem_notMem_of_not_countable _ rho polishSpace_rho _ hc
      E.property.2 Z hZ
    exact ⟨fun _ => x, hx, fun _ => hxZ⟩

/-- The tuples chosen for the enumerated obligations. -/
noncomputable def tuples : ∀ a, Fin (enum a).dim → ℕ → Bool :=
  freshTuples (fun a => (enum a).dim) (fun a => (enum a).target) denseSet
    (fun a Z hZ => obl_big (enum a) Z hZ) denseSet_countable

/-- The chosen tuples meet their obligations, avoid the dense set, and avoid earlier tuples. -/
theorem tuples_spec (a : Index) :
    tuples a ∈ (enum a).target ∧ (∀ i, tuples a i ∉ denseSet) ∧
      ∀ b < a, ∀ i j, tuples a i ≠ tuples b j :=
  freshTuples_spec (fun a => (enum a).dim) (fun a => (enum a).target) denseSet
    (fun a Z hZ => obl_big (enum a) Z hZ) denseSet_countable a

/-- Distinct stages share no coordinate. -/
theorem eq_of_tuples_eq {a b : Index} {i j} (h : tuples a i = tuples b j) : a = b :=
  eq_of_freshTuples_eq (fun a => (enum a).dim) (fun a => (enum a).target) denseSet
    (fun a Z hZ => obl_big (enum a) Z hZ) denseSet_countable h

/-- The points used at stage `a`. -/
noncomputable def coords (a : Index) : Set (ℕ → Bool) := range (tuples a)

/-- A point is used at only one stage. -/
theorem eq_of_mem_coords {a b : Index} {x : ℕ → Bool} (ha : x ∈ coords a)
    (hb : x ∈ coords b) : a = b := by
  obtain ⟨i, rfl⟩ := ha
  obtain ⟨j, hj⟩ := hb
  exact (eq_of_tuples_eq hj).symm

/-- The points used at the stages lie outside the dense set. -/
theorem notMem_denseSet_of_mem_coords {a : Index} {x : ℕ → Bool} (ha : x ∈ coords a) :
    x ∉ denseSet := by
  obtain ⟨i, rfl⟩ := ha
  exact (tuples_spec a).2.1 i

/-- Each obligation is met by a tuple whose coordinates are exactly the points used at its stage. -/
theorem exists_tuple (o : Obl) : ∃ p ∈ o.target, range p = coords (enum.symm o) := by
  have : ∀ a o, enum a = o → ∃ p ∈ o.target, range p = coords a := by
    rintro a _ rfl
    exact ⟨tuples a, (tuples_spec a).1, rfl⟩
  exact this _ o (enum.apply_symm_apply o)

/-- A family indexed by `Fin m` with `m ≤ 1` is constant. -/
theorem eq_of_le_one {m : ℕ} (hm : m ≤ 1) {Y : Type} (p : Fin m → Y) (i j : Fin m) :
    p i = p j := by
  congr 1
  ext
  have := i.isLt
  have := j.isLt
  omega

/-- The point chosen for an uncountable closed set lies in it. -/
theorem mem_of_mem_coords_closed (F : BigClosed) (k : Index) {x : ℕ → Bool}
    (hx : x ∈ coords (enum.symm (.inl (F, k)))) : x ∈ F.val := by
  obtain ⟨p, hp, hr⟩ := exists_tuple (.inl (F, k))
  rw [← hr] at hx
  obtain ⟨i, rfl⟩ := hx
  rw [eq_of_le_one le_rfl p i ⟨0, zero_lt_one⟩]
  exact hp

/-- The point chosen for a splitting is a common closure point of its halves. -/
theorem mem_of_mem_coords_split (E : BigSplit) {x : ℕ → Bool}
    (hx : x ∈ coords (enum.symm (.inr (.inr E)))) :
    x ∈ closure[rho] E.val ∩ closure[rho] (denseSet \ E.val) := by
  obtain ⟨p, hp, hr⟩ := exists_tuple (.inr (.inr E))
  rw [← hr] at hx
  obtain ⟨i, rfl⟩ := hx
  rw [eq_of_le_one le_rfl p i ⟨0, zero_lt_one⟩]
  exact hp

/-! ### The set `A` -/

/-- The set `A`: the dense set together with the points chosen for the obligations of the first
and third kinds. -/
def wageSet : Set (ℕ → Bool) :=
  {x | x ∈ denseSet ∨ ∃ a, (enum a).IsPoint ∧ x ∈ coords a}

/-- `A` meets every uncountable `rho`-closed set outside every countable set. -/
theorem wageSet_fat (F : Set (ℕ → Bool)) (hF : IsClosed[rho] F) (hFc : ¬ F.Countable)
    (G : Set (ℕ → Bool)) (hG : G.Countable) : ∃ x ∈ wageSet ∩ F, x ∉ G := by
  by_contra! h
  let F' : BigClosed := ⟨F, hF, hFc⟩
  have key : ∀ k : Index, ∃ x, x ∈ coords (enum.symm (.inl (F', k))) := fun k => by
    obtain ⟨p, -, hr⟩ := exists_tuple (.inl (F', k))
    exact ⟨p ⟨0, zero_lt_one⟩, hr ▸ mem_range_self _⟩
  choose x hxc using key
  have hxF : ∀ k, x k ∈ F := fun k => mem_of_mem_coords_closed F' k (hxc k)
  have hxA : ∀ k, x k ∈ wageSet := fun k => Or.inr ⟨_, by
    rw [Equiv.apply_symm_apply]; trivial, hxc k⟩
  have hinj : Function.Injective fun k => (⟨x k, h _ ⟨hxA k, hxF k⟩⟩ : G) := by
    intro k l hkl
    have hkl' : x k = x l := congrArg Subtype.val hkl
    have := enum.symm.injective (eq_of_mem_coords (hxc k) (hkl' ▸ hxc l))
    simpa using this
  have := hG.to_subtype
  have := (mk_le_of_injective hinj).trans mk_le_aleph0
  rw [cardinal_index] at this
  exact this.not_gt aleph0_lt_continuum

/-- The complement of `A` is weakly `n`-Bernstein. -/
theorem wageSet_compl_bernstein (n : ℕ) (K : Set (Fin n → ℕ → Bool)) (hK : IsClosed K)
    (hA : ∀ p ∈ K, ∃ i, p i ∈ wageSet) : IsNCountable K := by
  by_contra hunc
  obtain ⟨p, hpK, hr⟩ := exists_tuple (.inr (.inl ⟨n, ⟨K, hK, hunc⟩⟩))
  obtain ⟨i, hi⟩ := hA p hpK
  have hc : p i ∈ coords (enum.symm (.inr (.inl ⟨n, ⟨K, hK, hunc⟩⟩))) :=
    hr ▸ mem_range_self i
  rcases hi with hD | ⟨a, ha, hac⟩
  · exact notMem_denseSet_of_mem_coords hc hD
  · have := eq_of_mem_coords hac hc
    subst this
    rw [Equiv.apply_symm_apply] at ha
    exact ha

/-! ### The sequences -/

/-- The graph topology is first countable. -/
theorem firstCountable_rho : @FirstCountableTopology (ℕ → Bool) rho :=
  @SecondCountableTopology.to_firstCountableTopology _ rho secondCountable_rho

/-- Each point has a decreasing countable `rho`-neighbourhood basis. -/
theorem exists_antitone_basis_rho (x : ℕ → Bool) :
    ∃ U : ℕ → Set (ℕ → Bool), (@nhds _ rho x).HasAntitoneBasis U :=
  @Filter.exists_antitone_basis _ _
    (@FirstCountableTopology.nhds_generated_countable _ rho firstCountable_rho x)

/-- A decreasing countable `rho`-neighbourhood basis at each point. -/
noncomputable def nbhd (x : ℕ → Bool) : ℕ → Set (ℕ → Bool) :=
  (exists_antitone_basis_rho x).choose

/-- `nbhd x` is a decreasing `rho`-neighbourhood basis at `x`. -/
theorem nbhd_basis (x : ℕ → Bool) : (@nhds _ rho x).HasAntitoneBasis (nbhd x) :=
  (exists_antitone_basis_rho x).choose_spec

open Classical in
/-- The two sets a point of `A \ D` is approached from: the halves of the splitting it was
chosen for, or `D` twice. -/
noncomputable def halves (x : ℕ → Bool) : Set (ℕ → Bool) × Set (ℕ → Bool) :=
  if h : ∃ E : BigSplit, x ∈ coords (enum.symm (.inr (.inr E))) then
    (h.choose.val, denseSet \ h.choose.val)
  else (denseSet, denseSet)

/-- Every point is in the `rho`-closure of both of its halves, which are subsets of `D`. -/
theorem halves_spec (x : ℕ → Bool) :
    x ∈ closure[rho] (halves x).fst ∧ x ∈ closure[rho] (halves x).snd ∧
      (halves x).fst ⊆ denseSet ∧ (halves x).snd ⊆ denseSet := by
  unfold halves
  split_ifs with h
  · have := mem_of_mem_coords_split _ h.choose_spec
    exact ⟨this.1, this.2, h.choose.property.1, sdiff_subset⟩
  · exact ⟨mem_closure_denseSet x, mem_closure_denseSet x, subset_rfl, subset_rfl⟩

/-- The halves of the point chosen for a splitting are the two halves of that splitting. -/
theorem halves_eq (E : BigSplit) {x : ℕ → Bool} (hx : x ∈ coords (enum.symm (.inr (.inr E)))) :
    halves x = (E.val, denseSet \ E.val) := by
  have h : ∃ E : BigSplit, x ∈ coords (enum.symm (.inr (.inr E))) := ⟨E, hx⟩
  have hE : h.choose = E := by
    have := enum.symm.injective (eq_of_mem_coords h.choose_spec hx)
    simpa using this
  unfold halves
  rw [dite_eq_left h, hE]

open Classical in
/-- A point of `nbhd x k ∩ T`, if there is one. -/
noncomputable def approx (T : Set (ℕ → Bool)) (x : ℕ → Bool) (k : ℕ) : ℕ → Bool :=
  if h : (nbhd x k ∩ T).Nonempty then h.some else x

/-- If `x` is in the `rho`-closure of `T`, the approximant lies in `nbhd x k ∩ T`. -/
theorem approx_mem {T : Set (ℕ → Bool)} {x : ℕ → Bool} (hx : x ∈ closure[rho] T) (k : ℕ) :
    approx T x k ∈ nbhd x k ∩ T := by
  have h : (nbhd x k ∩ T).Nonempty :=
    (@mem_closure_iff_nhds _ rho _ _).mp hx _ ((nbhd_basis x).mem_of_mem trivial)
  unfold approx
  rw [dite_eq_left h]
  exact h.some_mem

open Classical in
/-- The sequences: constant on `D`, and otherwise alternating between the two halves. -/
noncomputable def wageSeq (x : ℕ → Bool) (m : ℕ) : ℕ → Bool :=
  if x ∈ denseSet then x
  else approx (if m % 2 = 0 then (halves x).fst else (halves x).snd) x (m / 2)

/-- Off `D`, the `m`-th term lies in `nbhd x (m / 2)` and in `D`. -/
theorem wageSeq_spec {x : ℕ → Bool} (hx : x ∉ denseSet) (m : ℕ) :
    wageSeq x m ∈ nbhd x (m / 2) ∧ wageSeq x m ∈ denseSet := by
  obtain ⟨h0, h1, s0, s1⟩ := halves_spec x
  unfold wageSeq
  rw [ite_eq_right hx]
  split_ifs
  · exact ⟨(approx_mem h0 _).1, s0 (approx_mem h0 _).2⟩
  · exact ⟨(approx_mem h1 _).1, s1 (approx_mem h1 _).2⟩

/-- Each sequence converges to its point in `rho`. -/
theorem wageSeq_tendsto (x : ℕ → Bool) : Tendsto (wageSeq x) atTop (@nhds _ rho x) := by
  by_cases hx : x ∈ denseSet
  · have : wageSeq x = fun _ => x := funext fun m => by simp [wageSeq, hx]
    rw [this]
    let : TopologicalSpace (ℕ → Bool) := rho
    exact tendsto_const_nhds
  · refine (nbhd_basis x).tendsto_right_iff.mpr fun k _ => eventually_atTop.mpr
      ⟨2 * k, fun m hm => (nbhd_basis x).antitone (show k ≤ m / 2 by omega)
        (wageSeq_spec hx m).1⟩

/-- Every splitting of `D` with uncountably many common closure points is realised. -/
theorem wageSet_split (E : Set (ℕ → Bool)) (hE : E ⊆ denseSet)
    (hunc : ¬ (closure[rho] E ∩ closure[rho] (denseSet \ E)).Countable) :
    ∃ x ∈ wageSet \ denseSet,
      ∀ N, (∃ m ≥ N, wageSeq x m ∈ E) ∧ (∃ m ≥ N, wageSeq x m ∉ E) := by
  let E' : BigSplit := ⟨E, hE, hunc⟩
  obtain ⟨p, -, hr⟩ := exists_tuple (.inr (.inr E'))
  have hx : p ⟨0, zero_lt_one⟩ ∈ coords (enum.symm (.inr (.inr E'))) := hr ▸ mem_range_self _
  set x := p ⟨0, zero_lt_one⟩
  have hxD := notMem_denseSet_of_mem_coords hx
  have hcl := mem_of_mem_coords_split E' hx
  have hhalf := halves_eq E' hx
  refine ⟨x, ⟨Or.inr ⟨_, by rw [Equiv.apply_symm_apply]; trivial, hx⟩, hxD⟩, fun N => ?_⟩
  refine ⟨⟨2 * N, by omega, ?_⟩, ⟨2 * N + 1, by omega, ?_⟩⟩
  · have e1 : 2 * N % 2 = 0 := by omega
    have e2 : 2 * N / 2 = N := by omega
    simp only [wageSeq, ite_eq_right hxD, e1, e2, ite_true, hhalf]
    exact (approx_mem hcl.1 N).2
  · have e1 : (2 * N + 1) % 2 = 1 := by omega
    have e2 : (2 * N + 1) / 2 = N := by omega
    simp only [wageSeq, ite_eq_right hxD, e1, e2, hhalf, one_ne_zero, ite_false]
    exact (approx_mem hcl.2 N).2.2

/-! ### The data -/

/-- Wage's data exist. -/
theorem nonempty_wageData : Nonempty WageData :=
  ⟨{ A := wageSet
     D := denseSet
     seq := wageSeq
     D_subset := fun _ hx => Or.inl hx
     D_countable := denseSet_countable
     D_dense := mem_closure_denseSet
     A_fat := wageSet_fat
     compl_bernstein := wageSet_compl_bernstein
     seq_mem := fun x _ m => by
       by_cases hx : x ∈ denseSet
       · simp [wageSeq, hx]
       · exact (wageSeq_spec hx m).2
     seq_tendsto := fun x _ => wageSeq_tendsto x
     seq_of_mem_D := fun x hx m => by simp [wageSeq, hx]
     split := wageSet_split }⟩

/-- A fixed choice of Wage's data. -/
noncomputable def wageData : WageData := Classical.choice nonempty_wageData

end TopologyByExample.Dimension.Wage
