/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.ClassIterate
public import TopologyByExample.Forcing.CreatureQSet.Params
public import TopologyByExample.Forcing.CreatureTower.Borel
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Bounds given by the sets of a tower

A set `T` decoded from a coordinate of the generic filter gives a class of bounds in the extension:
the exponential towers over the next element of `T`. If the iterands at the later stages localize
functions for these bounds, then the last model localizes functions along the sets of the tower.
The iterands which prolong the tower have the Laver property. For the other iterands we need
localization only for those bounds whose products below the elements of the last set of the tower
are smaller than the numbers of colours.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PPointLimit ProperIteration PartitionForcing ProperPreservation
  CreatureQSet

/-- The function is an exponential tower of fixed height over the next element of `T`. -/
@[expose] def Bounding (T : ZFSet.{u}) (b : ℕ → ℕ) : Prop :=
  ∃ a, ∀ n, ∃ j, Next T (zfNat n) (zfNat j) ∧ b n = CreatureQSet.tower a (j + 1)

/-- The next element is unique. -/
theorem Next.unique {T k : ZFSet.{u}} {i j : ℕ} (hi : Next T k (zfNat i))
    (hj : Next T k (zfNat j)) : i = j :=
  le_antisymm (zfNat_subset_iff.mp (hi.2.2 _ hj.1 hj.2.1)) (zfNat_subset_iff.mp
    (hj.2.2 _ hi.1 hi.2.1))

/-- An infinite set has a next element, which is a number. -/
theorem exists_next_nat {T : ZFSet.{u}} (hT : IsInfiniteSubOmega T) (n : ℕ) :
    ∃ j : ℕ, Next T (zfNat n) (zfNat j) := by
  obtain ⟨j, hj⟩ := exists_next hT (zfNat_mem_omega n)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hT.1 hj.1)
  exact ⟨j, hj⟩

/-- Exponential towers belong to every model. -/
theorem exists_width_tower {V : Set ZFSet.{u}} [TransitiveModel V] (a : ℕ) :
    ∃ φ, Width V (fun j ↦ CreatureQSet.tower a (j + 1)) φ := by
  refine exists_width_of_primrec (Primrec.nat_iff.mp ?_)
  induction a with
  | zero => exact Primrec.succ
  | succ a ih => exact (Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) ih

/-- The formula which says that the pair `ρ 0` belongs to the graph of an exponential tower over
the next element of the decoded set. -/
private def GraphOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ n ∈ ρ 2, ∃ m ∈ ρ 2, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair n m ∧ ZFSet.pair j m ∈ ρ 6 ∧
    (∃ k ∈ ρ 2, ∃ p ∈ ρ 1, ∃ σ ∈ W, ZFSet.pair (ρ 5) σ ∈ p ∧ ∀ t ∈ ρ 3,
      (∃ q ∈ ρ 1, ∃ y ∈ W, ZFSet.pair t y ∈ ρ 4 ∧ ZFSet.pair y q ∈ σ) → ZFSet.pair k j ∈ t) ∧
    n ∈ j ∧ ∀ i ∈ ρ 2, (∃ k ∈ ρ 2, ∃ p ∈ ρ 1, ∃ σ ∈ W, ZFSet.pair (ρ 5) σ ∈ p ∧ ∀ t ∈ ρ 3,
      (∃ q ∈ ρ 1, ∃ y ∈ W, ZFSet.pair t y ∈ ρ 4 ∧ ZFSet.pair y q ∈ σ) → ZFSet.pair k i ∈ t) →
      n ∈ i → j ⊆ i

open CanjarIteration in
private theorem pure_graphOn : PureFormula (GraphOn.{u}) := by
  unfold GraphOn
  repeat' first
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula

private theorem graphOn_iff {N : Set ZFSet.{u}} [TransitiveModel N] {g ξ τ : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} {f : ℕ → ℕ} (hg : g ∈ N) (hτ : ∀ j m : ℕ,
      ZFSet.pair (zfNat j) (zfNat m) ∈ τ ↔ m = f j) (h1 : ρ 1 = g) (h2 : ρ 2 = ZFSet.omega)
    (h3 : ρ 3 = finSeqs ZFSet.omega) (h4 : ρ 4 = checkGraph) (h5 : ρ 5 = ξ) (h6 : ρ 6 = τ)
    {n m : ℕ} (h0 : ρ 0 = ZFSet.pair (zfNat n) (zfNat m)) :
    GraphOn N ρ ↔ ∃ j, Next (coordSet g ξ) (zfNat n) (zfNat j) ∧ m = f j := by
  let r : ℕ → ZFSet.{u} := fun | 2 => ρ 3 | 4 => ρ 4 | 7 => ρ 2 | _ => ρ 1
  have hv (i : ZFSet.{u}) (hi : i ∈ ZFSet.omega) :
      ValueOn N r (ρ 5) i ↔ i ∈ coordSet g ξ := by
    rw [valueOn_iff (ρ := r) hg h3 h4 h2 h1, h5]
    exact (ZFSet.mem_sep.trans (and_iff_right hi)).symm
  have hd : GraphOn N ρ ↔ ∃ n ∈ ρ 2, ∃ m ∈ ρ 2, ∃ j ∈ ρ 2, ρ 0 = ZFSet.pair n m ∧
      ZFSet.pair j m ∈ ρ 6 ∧ ValueOn N r (ρ 5) j ∧ n ∈ j ∧
        ∀ i ∈ ρ 2, ValueOn N r (ρ 5) i → n ∈ i → j ⊆ i := Iff.rfl
  rw [hd, h2, h0, h6]
  constructor
  · rintro ⟨n', hn', m', hm', j, hj, he, hjm, hjT, hnj, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨j, ⟨(hv _ hj).mp hjT, hnj, fun i hi hni ↦
      have hiω := (ZFSet.mem_sep.mp hi).1
      h i hiω ((hv i hiω).mpr hi) hni⟩, (hτ _ _).mp hjm⟩
  · rintro ⟨j, ⟨hjT, hnj, h⟩, hm⟩
    exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega m, _, zfNat_mem_omega j, rfl,
      (hτ _ _).mpr hm, (hv _ (zfNat_mem_omega j)).mpr hjT, hnj,
        fun i hi hiT hni ↦ h i ((hv i hi).mp hiT) hni⟩

section Name

variable {M : CTM.{u}} {R : ForcingPoset M.carrier} {ξ : ZFSet.{u}}

/-- There is a name for each exponential tower over the next element of the decoded set. -/
private theorem exists_name (hξ : ξ ∈ M.carrier) (a : ℕ) :
    ∃ φ ∈ M.carrier, ∀ G, IsGeneric R G → ∀ n x, Reads G φ (zfNat n) x ↔
      ∃ j, Next (coordSet (genericSet R G) ξ) (zfNat n) (zfNat j) ∧
        x = zfNat (CreatureQSet.tower a (j + 1)) := by
  obtain ⟨τ, hτ⟩ := exists_width_tower (V := M.carrier) a
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := R.P_mem
  obtain ⟨E, hE, -, hEG⟩ := exists_forcing_relation M R pure_graphOn (prod_mem hω hω)
    (names := []) (consts := [ZFSet.omega, finSeqs ZFSet.omega, checkGraph, ξ, τ]) (by simp)
    (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hω, finSeqs_mem_of_mem hω, checkGraph_mem, hξ, hτ.mem⟩)
  let φ := ZFSet.pairSep (fun n a ↦ ∃ p ∈ R.P, ∃ m ∈ ZFSet.omega.{u}, a = ZFSet.pair p m ∧
    ∃ z ∈ ZFSet.prod ZFSet.omega ZFSet.omega, z = ZFSet.pair n m ∧ ZFSet.pair p z ∈ E)
      ZFSet.omega (ZFSet.prod R.P ZFSet.omega)
  have hωω := prod_mem hω hω
  have hφ : φ ∈ M.carrier := pairSep_mem (by zfdef) hω (prod_mem hP hω)
  have hi {n p m : ZFSet.{u}} : ZFSet.pair n (ZFSet.pair p m) ∈ φ ↔ n ∈ ZFSet.omega ∧
      m ∈ ZFSet.omega ∧ p ∈ R.P ∧ ZFSet.pair p (ZFSet.pair n m) ∈ E := by
    constructor
    · intro h
      obtain ⟨_, hn, _, -, heq, p', hp, m', hm, he, _, -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hm, hp, h⟩
    · rintro ⟨hn, hm, hp, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨n, hn, _, ZFSet.pair_mem_prod.mpr ⟨hp, hm⟩, rfl, p, hp, m, hm,
        rfl, _, ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩, rfl, h⟩
  refine ⟨φ, hφ, fun G hG n x ↦ ?_⟩
  have : TransitiveModel (genericExtension M.carrier R.P G) := (M.extend _ hG).model
  have key (m : ℕ) := (hEG G hG (ZFSet.pair (zfNat n) (zfNat m)) (ZFSet.pair_mem_prod.mpr
    ⟨zfNat_mem_omega n, zfNat_mem_omega m⟩)).symm.trans (graphOn_iff
      (g := genericSet R G) (ξ := ξ) (genericSet_mem_genericExtension _ hG.toIsFilter)
      (fun j m ↦ CreatureQSet.Width.pair_iff hτ) rfl rfl rfl rfl rfl rfl rfl)
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨-, hx, -, h⟩ := hi.mp h
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨j, hj, rfl⟩ := (key m).mp ⟨p, hp, h⟩
    exact ⟨j, hj, rfl⟩
  · rintro ⟨j, hj, rfl⟩
    obtain ⟨p, hp, h⟩ := (key _).mpr ⟨j, hj, rfl⟩
    exact ⟨p, hp, hi.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _, hG.subset hp, h⟩⟩

/-- The class of exponential towers over the next element of the set decoded from a coordinate. -/
@[expose] def nextBounds (R : ForcingPoset M.carrier) (hξ : ξ ∈ M.carrier)
    (hT : ∀ G, IsGeneric R G → IsInfiniteSubOmega (coordSet (genericSet R G) ξ)) :
    BoundName R where
  Bound G := Bounding (coordSet (genericSet R G) ξ)
  pow := fun ⟨a, h⟩ ↦ ⟨a + 1, fun n ↦
    let ⟨j, hj, he⟩ := h n
    ⟨j, hj, congrArg (2 ^ ·) he⟩⟩
  exists_bound {G} hG := by
    choose j hj using exists_next_nat (hT G hG)
    exact ⟨fun n ↦ j n + 1, 0, fun n ↦ ⟨j n, hj n, rfl⟩⟩
  forced {G b} hG := by
    rintro ⟨a, hb⟩
    obtain ⟨φ, hφ, h⟩ := exists_name (R := R) hξ a
    refine ⟨φ, hφ, fun n x hx ↦ ?_, _, hG.one_mem, fun H hH _ ↦ ?_⟩
    · obtain ⟨j, hj, rfl⟩ := (h G hG n x).mp hx
      obtain ⟨i, hi, he⟩ := hb n
      rw [he, hi.unique hj]
    · choose j hj using exists_next_nat (hT H hH)
      exact ⟨fun n ↦ CreatureQSet.tower a (j n + 1), ⟨a, fun n ↦ ⟨j n, hj n, rfl⟩⟩,
        fun n ↦ (h H hH n _).mpr ⟨j n, hj n, rfl⟩⟩

end Name

/-- Products of bounds given by `T` below almost all elements of `T` are at most the numbers of
colours. -/
theorem Bounding.prod_le {T T' : ZFSet.{u}} {b : ℕ → ℕ} (h : Bounding T b)
    (hT : AlmostSubset T' T) :
    ∀ᶠ i in Filter.atTop, zfNat i ∈ T' → ∏ t ∈ Finset.range i, b t ≤ Num.C i := by
  obtain ⟨a, h⟩ := h
  obtain ⟨N, hN, hTN⟩ := hT
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  filter_upwards [Filter.eventually_ge_atTop (N + a + 4)] with i hi hiT
  have hiT := hTN _ hiT (zfNat_mem_iff.mpr (by omega))
  obtain ⟨X, hX⟩ : ∃ X, CreatureQSet.tower a (i + 1) = X := ⟨_, rfl⟩
  have hiX : i + 1 ≤ X := hX ▸ le_tower a _
  calc ∏ t ∈ Finset.range i, b t ≤ ∏ _t ∈ Finset.range i, X := Finset.prod_le_prod fun t ht ↦ by
        obtain ⟨j, hj, he⟩ := h t
        rw [he, ← hX]
        exact tower_mono_right a (Nat.succ_le_succ (zfNat_subset_iff.mp (hj.2.2 _ hiT
          (zfNat_mem_iff.mpr (Finset.mem_range.mp ht)))))
    _ = X ^ i := by rw [Finset.prod_const, Finset.card_range]
    _ ≤ (2 ^ X) ^ X := (Nat.pow_le_pow_left Nat.lt_two_pow_self.le _).trans
        (Nat.pow_le_pow_right (Nat.two_pow_pos _) (by omega))
    _ = 2 ^ (X * X) := (pow_mul _ _ _).symm
    _ ≤ 2 ^ 2 ^ 2 ^ X := by
        refine Nat.pow_le_pow_right two_pos ?_
        have h1 : X ≤ 2 ^ X := Nat.lt_two_pow_self.le
        have h2 : X + X ≤ 2 ^ X := by
          obtain ⟨Y, rfl⟩ : ∃ Y, X = Y + 1 := ⟨X - 1, by omega⟩
          have : Y + 1 ≤ 2 ^ Y := Nat.lt_two_pow_self
          rw [pow_succ]
          omega
        calc X * X ≤ 2 ^ X * 2 ^ X := Nat.mul_le_mul h1 h1
          _ = 2 ^ (X + X) := (pow_add _ _ _).symm
          _ ≤ _ := Nat.pow_le_pow_right two_pos h2
    _ = CreatureQSet.tower (a + 3) (i + 1) := by rw [← hX]; rfl
    _ ≤ CreatureQSet.tower i (i + 1) := tower_mono_left (by omega) _
    _ ≤ Num.C i := tower_mono_right i (by have := Nat.two_pow_pos (Num.prev i); omega)

section Iteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {E : ZFSet.{u}}

/-- The iterand at the stages outside `E` localizes functions for all classes of bounds whose
products below almost all elements of the last set of the tower are at most the numbers of
colours. -/
@[expose] def LocalizesBelow (S : CSIterSpec M (aleph2In M.carrier)) (E : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ aleph2In M.carrier), γ ∉ E → ∀ K
    (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) K) H
    (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
      ∃ δ ∈ γ, δ ∈ E ∧ (∀ ξ ∈ γ, ξ ∈ E → ξ ⊆ δ) ∧ ∀ 𝓑 : (ℕ → ℕ) → Prop,
        (∀ b, 𝓑 b → ∀ᶠ i in Filter.atTop,
          zfNat i ∈ coordSet (genericSet (P S (ZFSet.mem_insert_of_mem _ hγ)) K) δ →
            ∏ t ∈ Finset.range i, b t ≤ Num.C i) →
          LocalizesIn (widths M.carrier) 𝓑 (M.extend _ hK).carrier
            ((M.extend _ hK).extend _ hH).carrier

/-- Outside the tower localise either for every class of bounds, or for
those controlled by a last member of the tower. -/
@[expose] def LocalizesOutside (S : CSIterSpec M (aleph2In M.carrier)) (E : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ aleph2In M.carrier), γ ∉ E → ∀ K
    (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) K) H
    (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
      (∀ 𝓑, LocalizesIn (widths M.carrier) 𝓑 (M.extend _ hK).carrier
        ((M.extend _ hK).extend _ hH).carrier) ∨
      ∃ δ ∈ γ, δ ∈ E ∧ (∀ ξ ∈ γ, ξ ∈ E → ξ ⊆ δ) ∧ ∀ 𝓑 : (ℕ → ℕ) → Prop,
        (∀ b, 𝓑 b → ∀ᶠ i in Filter.atTop,
          zfNat i ∈ coordSet (genericSet (P S (ZFSet.mem_insert_of_mem _ hγ)) K) δ →
            ∏ t ∈ Finset.range i, b t ≤ Num.C i) →
          LocalizesIn (widths M.carrier) 𝓑 (M.extend _ hK).carrier
            ((M.extend _ hK).extend _ hH).carrier

/-- The special case in which the tower always has a last member. -/
theorem LocalizesBelow.outside (h : LocalizesBelow S E) : LocalizesOutside S E :=
  fun γ hγ hn K hK H hH ↦ .inr (h γ hγ hn K hK H hH)

namespace SelectiveSteps

variable {O : ZFSet.{u}} (hS : SelectiveSteps S E O)

include hS

/-- At the stages in `E` the iterand prolongs the tower. -/
theorem stage {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E)
    {K : Set ZFSet.{u}} (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Prolongs (M.extend _ hK) ((csIterStageQ M S hβ).eval hK)
      (tower (M.extend _ hK).carrier E (genericSet (P S (ZFSet.mem_insert_of_mem _ hβ)) K)) :=
  hS.step β hβ hβE K hK (hS.selective β hβ hβE K hK)

/-- The decoded sets are infinite. -/
theorem coordSet_infinite {ξ γ : ZFSet.{u}} {hγ : γ ∈ insert (aleph2In M.carrier) _}
    (hξγ : ξ ∈ γ) (hξE : ξ ∈ E) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hγ) G) :
    IsInfiniteSubOmega (coordSet (genericSet (P S hγ) G) ξ) := by
  have hξ := csIter_subset_kappa S hγ hξγ
  obtain ⟨H, hH, hP, -, -, he⟩ := exists_coord hS.toUsesSteps hG hξ hξE hξγ (hS.selective ξ hξ hξE)
  exact he ▸ hP.inf _ hH

/-- **Localization along a tower.** If the iterands outside `E` localize functions for the bounds
given by the last set of the tower or without restrictions, then the last model localizes
functions along each set of the tower. -/
theorem capturesTower (hB : LocalizesOutside S E) {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) : CapturesTower S E hG := by
  intro ξ hξ hξE hs hJ
  have hξs : ξ ∈ insert ξ ξ := ZFSet.mem_insert _ _
  let 𝓑 := nextBounds (P S hs) (trans aleph2In_mem hξ) fun _ hG ↦
    hS.coordSet_infinite hξs hξE hG
  have hsub := csIter_subset_kappa S hs
  have hstep : StepsLocalize (widths M.carrier) S hs 𝓑 := by
    intro γ hγ hdγ K hK H hH
    have hγ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
    have hξγ : ξ ∈ γ := hdγ hξs
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    by_cases hγE : γ ∈ E
    · refine Localizes.localizesIn (fun c γ hc hg h1 X hX ↦ ?_) _ _
      exact (hS.stage hγ hγE hK).laver H hH c γ ⟨hMK hc.mem, hc.func, hc.val⟩ hg h1 X (hMK hX)
    rcases hB γ hγ hγE K hK H hH with h | ⟨δ, hδγ, hδE, hmax, h⟩
    · exact h _
    refine h _ fun b hb ↦ ?_
    have hb : Bounding (coordSet (genericSet (P S hs) {p | p ∈ (P S hs).P ∧ p ∈ K}) ξ) b := hb
    rw [coordSet_restrict hS.toUsesSteps hdγ hK hξ hξE hξs] at hb
    exact hb.prod_le (coordSet_almostSubset hS.toUsesSteps (fun η hη hηE _ ↦ hS.selective η hη hηE)
      hK hδγ hδE hξγ hξE (hmax ξ hξγ hξE))
  have h := between_iteration (𝒲 := widths M.carrier) hS.proper _ (ZFSet.mem_insert _ _) _ hs 𝓑
    hstep hsub G hG
  obtain ⟨γ, hγ⟩ := exists_width_of_primrec (V := M.carrier) Num.primrec_s'
  have hc := coordSet_restrict (hδ := hs) hS.toUsesSteps hsub hG hξ hξE hξs
  rw [← hc]
  refine .of_localizesIn h (hS.coordSet_infinite hξs hξE hJ) hγ grows_s'
    (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n)) wide_s' fun b hb ↦ ⟨0, hb⟩

end SelectiveSteps

variable {O : ZFSet.{u}} (hS : UsesSteps S E O) (hE : SpacedBy (aleph2In M.carrier) E O)

include hS hE

/-- At the stages in `E` the iterand prolongs the tower. -/
theorem UsesSteps.stage {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hβE : β ∈ E)
    {K : Set ZFSet.{u}} (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Prolongs (M.extend _ hK) ((csIterStageQ M S hβ).eval hK)
      (tower (M.extend _ hK).carrier E (genericSet (P S (ZFSet.mem_insert_of_mem _ hβ)) K)) :=
  (hS.of_spaced hE).stage hβ hβE hK

/-- The decoded sets are infinite. -/
theorem coordSet_infinite {ξ γ : ZFSet.{u}} {hγ : γ ∈ insert (aleph2In M.carrier) _}
    (hξγ : ξ ∈ γ) (hξE : ξ ∈ E) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hγ) G) :
    IsInfiniteSubOmega (coordSet (genericSet (P S hγ) G) ξ) :=
  (hS.of_spaced hE).coordSet_infinite hξγ hξE hG

/-- **Localization along a tower.** If the iterands outside `E` localize functions for the bounds
given by the last set of the tower, then the last model localizes functions along each set of the
tower. -/
theorem capturesTower (hB : LocalizesBelow S E) {G : Set ZFSet.{u}}
    (hG : IsGeneric (P S (ZFSet.mem_insert _ _)) G) : CapturesTower S E hG :=
  (hS.of_spaced hE).capturesTower hB.outside hG

end Iteration

end TopologyByExample.Forcing.CreatureTower
