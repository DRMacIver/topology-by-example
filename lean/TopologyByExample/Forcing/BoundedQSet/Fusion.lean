/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Step
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# Fusion of coding conditions

Given countably many requirements on coding conditions, each of which can be met by an extension
step inside a countable elementary submodel `N`, there is a condition `q` such that the `n`-th
requirement is met by every extension of `q` which is defined on a finite set of numbers.
For rapid towers this set has at most `n` members.

In the construction the values on the row of the tower at the height of `N` are taken from sets
which may change from step to step. The general theorem (`fusion_of_next`) has two hypotheses: the
extension step is possible for every set of values permitted at the step, and permitted sets guess
the values on countably many rows. If the extension step is possible for all sets of values at once
(`fusion_of_steps`), then a single set of values is enough. This is the case for a requirement which
is met by all conditions of some set of `N` that can be decided (`fusion`).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PPointLimit

/-- Below the condition `p`, which is free on `F`, some set of the submodel `N` consisting of
conditions meeting the requirement `n` can be decided. -/
def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (N C e R n p F : ZFSet.{u}) : Prop :=
  ∃ D ∈ N, D ⊆ C ∧ (∀ r ∈ D, ZFSet.pair n r ∈ R) ∧
    ∀ m : ℕ, ∀ w ∈ powersetIn V ZFSet.omega.{u}, w ⊆ zfNat m →
      ∃ r ∈ C, Reaches C e p F D (zfNat m) w r

/-- The conclusion of the extension step for the requirement `n` below the condition `p`, which is
free on `F`: beyond some number the condition can be extended in the submodel `N` without values on
the row of the tower at the height of `N`, whatever values are prescribed on that row, so that all
extensions defined on `F` meet the requirement. -/
def StepAt (V : Set ZFSet.{u}) [TransitiveModel V] (N C A B e R n p F : ZFSet.{u}) : Prop :=
  ∀ l ∈ aleph1In V, l ∈ N → ∃ m : ℕ, ∀ t ∈ V, ∃ r ∈ N, r ∈ C ∧ r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧
    (∀ s ∈ C, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair n s ∈ R) ∧
    (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A → ¬Free e r (zfNat k)) ∧
    ∀ k : ℕ, ZFSet.pair (Model.height V N) (zfNat k) ∈ B → ¬Free e r (zfNat k) →
      k < m ∧ (Free e p (zfNat k) → Follows e r t (zfNat k))

/-- The condition `r` can follow `p` at stage `n` of the construction. -/
def Next (V : Set ZFSet.{u}) [TransitiveModel V] (C A B e R ν δ n p F t M r : ZFSet.{u}) : Prop :=
  (r ⊆ p ∧ (∀ k ∈ F, Free e r k) ∧
    ∀ s ∈ C, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair n s ∈ R) ∧
  (∀ l ∈ aleph1In V, ZFSet.pair n l ∈ ν → Ev fun k ↦ ZFSet.pair l k ∈ A → ¬Free e r k) ∧
  (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair δ k ∈ B → ¬Free e r k →
    k ∈ M ∧ (Free e p k → Follows e r t k)) ∧
  ∃ c ∈ M, ZFSet.pair c r ∈ ν

/-- The number `M` bounds the next conditions for all stages described by numbers up to `x`, where
the sets of values are permitted by `E` for numbers up to `x` as well. -/
def MoveBound (V : Set ZFSet.{u}) [TransitiveModel V] (C A B e R ν E δ p₀ x M : ZFSet.{u}) :
    Prop :=
  ∀ c ∈ insert x x, ∀ p ∈ C, ZFSet.pair c p ∈ ν → p ⊆ p₀ → ∀ n ∈ insert x x,
    ∀ F ∈ powersetIn V ZFSet.omega.{u}, F ⊆ insert x x → (∀ k ∈ F, Free e p k) →
      ∀ d ∈ insert x x, ∀ t ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair d t ∈ E →
        ∃ r ∈ C, Next V C A B e R ν δ (insert n n) p F t M r

/-- The sets of values permitted by `E` guess the set `Y` on the rows with index in `j`: the members
of a sequence of permitted sets have the values given by `Y` on each row, from some place in the
sequence and some place on the row on. -/
def Guesses (V : Set ZFSet.{u}) [TransitiveModel V] (A Y E j : ZFSet.{u}) : Prop :=
  ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega (powersetIn V ZFSet.omega.{u}) g ∧
    (∃ m : ℕ, ∀ i : ℕ, ∃ d ≤ max m i, ZFSet.pair (zfNat d) (apply g (zfNat i)) ∈ E) ∧
    ∀ l ∈ j, ∃ n : ℕ, ∀ i k, n ≤ i → n ≤ k → ZFSet.pair l (zfNat k) ∈ A →
      (zfNat k ∈ apply g (zfNat i) ↔ l ∈ Y)

/-- The points of the row `j` of `B` between `a` and `b`. -/
def segment (B j a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ZFSet.pair j y ∈ B ∧ a ⊆ y ∧ y ⊆ b) ZFSet.omega

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p p₀ F D l θ N R ν E δ : ZFSet.{u}}

/-- The bound in the construction can be increased. -/
theorem Next.mono {C n t M M' r : ZFSet.{u}} (h : Next V C A B e R ν δ n p F t M r)
    (hM : M ⊆ M') : Next V C A B e R ν δ n p F t M' r := by
  obtain ⟨h₁, h₂, h₃, c, hc, h₄⟩ := h
  exact ⟨h₁, h₂, fun k hk hB hf ↦ ⟨hM (h₃ k hk hB hf).1, (h₃ k hk hB hf).2⟩, c, hM hc, h₄⟩

/-- At most one index of a row has the number `n`, and there is an index of the submodel which is
equal to it if it exists. -/
theorem exists_index (hm : Model V θ N) (hν : IsSurjection ZFSet.omega N ν) (hpN : p ∈ N) (n : ℕ) :
    ∃ l ∈ aleph1In V, l ∈ N ∧ ∀ l' ∈ aleph1In V, ZFSet.pair (zfNat n) l' ∈ ν → l' = l := by
  by_cases hex : ∃ l ∈ aleph1In V, ZFSet.pair (zfNat n) l ∈ ν
  · obtain ⟨l, hl, hln⟩ := hex
    exact ⟨l, hl, (ZFSet.pair_mem_prod.mp (hν.1.1 hln)).2,
      fun l' _ h ↦ (isFunction_of_isFunc hν.1).2 _ _ _ h hln⟩
  · exact ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero, elemSubmodel_omega_subset hm.mem
      hm.regular hm.omega hm.elem.2.2 ⟨p, hpN⟩ ZFSet.omega_zero,
      fun l' hl' h ↦ (hex ⟨l', hl', h⟩).elim⟩

namespace Setting

variable {mode : GapDemand} (S : Setting V B A e Y mode)

local notation "𝒞" => Cnd V B A e Y mode

include S

/-- For countably many rows of `A` there is a set of numbers which almost contains the rows with
index in `Y`, and is almost disjoint from the others. -/
theorem exists_guess {j : ZFSet.{u}} (hj : j ∈ aleph1In V) :
    ∃ t ∈ powersetIn V ZFSet.omega.{u}, ∀ l ∈ j, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair l (zfNat k) ∈ A → (zfNat k ∈ t ↔ l ∈ Y) := by
  have hω := omega_mem (M := V)
  have hA := S.memA
  have hY := S.memY
  have hjV := trans aleph1In_mem hj
  have hj1 {l} (hl : l ∈ j) : l ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hj hl
  obtain ⟨h, hh, hf, hinj⟩ := isCountableIn_of_mem_aleph1In hj
  have hval {l} (hl : l ∈ j) : ∃ n : ℕ, ZFSet.pair l (zfNat n) ∈ h := by
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain hf hl)
    exact ⟨n, hn ▸ pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hl)⟩
  have huniq {l a b} (h₁ : ZFSet.pair l a ∈ h) (h₂ : ZFSet.pair l b ∈ h) : a = b :=
    (isFunction_of_isFunc hf).2 _ _ _ h₁ h₂
  -- rows with small number are almost disjoint from a given one
  have hsmall {l} (hl : l ∈ j) (n : ℕ) (hn : ZFSet.pair l (zfNat n) ∈ h) :
      ∀ᶠ k : ℕ in Filter.atTop, ∀ i ∈ j, ∀ a ∈ zfNat.{u} n, ZFSet.pair i a ∈ h →
        ZFSet.pair i (zfNat k) ∈ A → ZFSet.pair l (zfNat k) ∉ A := by
    have key : ∀ᶠ k : ℕ in Filter.atTop, ∀ a ∈ Finset.range n, ∀ i ∈ j,
        ZFSet.pair i (zfNat a) ∈ h → ZFSet.pair i (zfNat k) ∈ A →
          ZFSet.pair l (zfNat k) ∉ A := by
      refine (Filter.eventually_all_finset _).mpr fun a ha ↦ ?_
      by_cases hex : ∃ i ∈ j, ZFSet.pair i (zfNat a) ∈ h
      · obtain ⟨i, hi, hia⟩ := hex
        have hne : i ≠ l := by
          rintro rfl
          have := zfNat_injective (huniq hia hn)
          exact absurd (Finset.mem_range.mp ha) (by omega)
        filter_upwards [S.coding.disjoint (hj1 hi) (hj1 hl) hne] with k hk i' hi' h'
        obtain rfl := hinj i hi i' hi' _ (zfNat_mem_omega a) hia h'
        exact hk
      · exact .of_forall fun k i hi h ↦ (hex ⟨i, hi, h⟩).elim
    filter_upwards [key] with k hk i hi a ha
    obtain ⟨a, ha, rfl⟩ := mem_zfNat_nat_iff.mp ha
    exact hk a (Finset.mem_range.mpr (zfNat_mem_iff.mp ha)) i hi
  let P k := ∃ l ∈ j, l ∈ Y ∧ ZFSet.pair l k ∈ A ∧ ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair l n ∈ h →
    ∀ i ∈ j, ∀ a ∈ n, ZFSet.pair i a ∈ h → ZFSet.pair i k ∉ A
  refine ⟨ZFSet.sep P ZFSet.omega, (mem_powersetIn hω).mpr
    ⟨sep_mem_of_definable (by unfold P; zfdef) hω, ZFSet.sep_subset⟩, fun l hl ↦ ?_⟩
  obtain ⟨n, hn⟩ := hval hl
  filter_upwards [hsmall hl n hn] with k hk hkA
  constructor
  · intro h
    obtain ⟨-, i, hi, hiY, hiA, hmin⟩ := ZFSet.mem_sep.mp h
    obtain ⟨a, ha⟩ := hval hi
    rcases lt_trichotomy a n with han | rfl | hna
    · exact (hk i hi _ (zfNat_mem_iff.mpr han) ha hiA hkA).elim
    · exact hinj i hi l hl _ (zfNat_mem_omega a) ha hn ▸ hiY
    · exact (hmin _ (zfNat_mem_omega a) ha l hl _ (zfNat_mem_iff.mpr hna) hn hkA).elim
  · refine fun hY ↦ ZFSet.mem_sep.mpr ⟨zfNat_mem_omega k, l, hl, hY, hkA,
      fun n' _ hn' i hi a ha hia hiA ↦ ?_⟩
    obtain rfl := huniq hn hn'
    exact hk i hi a ha hia hiA hkA

omit S in
/-- The extension step gives the next condition, for all sets of values at once. -/
private theorem exists_next (hm : Model V θ N)
    (hν : IsSurjection ZFSet.omega N ν) (hpN : p ∈ N) (n : ℕ)
    (h : StepAt V N 𝒞 A B e R (zfNat n) p F) :
    ∀ᶠ M : ℕ in Filter.atTop, ∀ t ∈ powersetIn V ZFSet.omega.{u}, ∃ r ∈ 𝒞,
      Next V 𝒞 A B e R ν (Model.height V N) (zfNat n) p F t (zfNat M) r := by
  have hω := omega_mem (M := V)
  obtain ⟨l, hl, hlN, hln⟩ := exists_index hm hν hpN n
  obtain ⟨m, hstep⟩ := h l hl hlN
  have hmV : zfNat.{u} m ∈ V := trans hω (zfNat_mem_omega m)
  have key := uniform_nat (V := V) (m := m) (R := fun w M ↦ ∃ r ∈ 𝒞,
    Next V 𝒞 A B e R ν (Model.height V N) (zfNat n) p F w (zfNat M) r ∧
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair (Model.height V N) k ∈ B → ¬Free e r k → k ∈ zfNat.{u} m)
    fun w hw ↦ by
      obtain ⟨r, hrN, hr, hrp, hrF, hrD, hrl, hrt⟩ := hstep w ((mem_powersetIn hmV).mp hw).1
      obtain ⟨c, hc, hcr⟩ := hν.2 r hrN
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      filter_upwards [Filter.eventually_ge_atTop m, Filter.eventually_gt_atTop c] with M hM hcM
      refine ⟨r, hr, ⟨⟨hrp, hrF, hrD⟩, fun l' hl' h ↦ ?_,
        fun k hk hkB hkr ↦ ?_, _, zfNat_mem_iff.mpr hcM, hcr⟩, fun k hk hkB hkr ↦ ?_⟩
      · exact hln l' hl' h ▸ ev_iff.mpr hrl
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨h₁, h₂⟩ := hrt k hkB hkr
        exact ⟨zfNat_mem_iff.mpr (by omega), h₂⟩
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        exact zfNat_mem_iff.mpr (hrt k hkB hkr).1
  filter_upwards [key] with M hM t ht
  have htV := ((mem_powersetIn hω).mp ht).1
  obtain ⟨r, hr, ⟨h₁, h₂, h₃, h₄⟩, h₅⟩ := hM (t ∩ zfNat m) (mem_subsets
    (TransitiveModel.inter_mem htV hmV) fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  refine ⟨r, hr, h₁, h₂, fun k hk hkB hkr ↦ ⟨(h₃ k hk hkB hkr).1, fun hkp ↦ ?_⟩, h₄⟩
  have hkm := h₅ k hk hkB hkr
  obtain ⟨h₆, h₇⟩ := (h₃ k hk hkB hkr).2 hkp
  exact ⟨fun h ↦ h₆ (ZFSet.mem_inter.mpr ⟨h, hkm⟩),
    fun h ↦ h₇ fun h' ↦ h (ZFSet.mem_inter.mp h').1⟩

omit S in
/-- There is a bound for the next conditions for all stages up to a given number. -/
private theorem exists_bound (hν : IsSurjection ZFSet.omega N ν)
    (h : ∀ n d : ℕ, ∀ r ∈ N, r ∈ 𝒞 → r ⊆ p₀ → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
      (∀ k ∈ F, Free e r k) → ∀ᶠ M : ℕ in Filter.atTop, ∀ t ∈ powersetIn V ZFSet.omega.{u},
        ZFSet.pair (zfNat d) t ∈ E → ∃ s ∈ 𝒞,
          Next V 𝒞 A B e R ν (Model.height V N) (zfNat n) r F t (zfNat M) s)
    (x : ℕ) :
    ∃ M : ℕ, MoveBound V 𝒞 A B e R ν E (Model.height V N) p₀ (zfNat x)
      (zfNat M) := by
  have hω := omega_mem (M := V)
  have hxV : zfNat.{u} (x+1) ∈ V := trans hω (zfNat_mem_omega _)
  have key : ∀ᶠ M : ℕ in Filter.atTop, ∀ c ∈ Finset.range (x+1), ∀ n ∈ Finset.range (x+1),
      ∀ d ∈ Finset.range (x+1), ∀ F ∈ powersetIn V (zfNat.{u} (x+1)), ∀ p ∈ 𝒞,
        ZFSet.pair (zfNat c) p ∈ ν → p ⊆ p₀ → (∀ k ∈ F, Free e p k) →
          ∀ t ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair (zfNat d) t ∈ E → ∃ r ∈ 𝒞,
            Next V 𝒞 A B e R ν (Model.height V N) (zfNat (n+1)) p F t (zfNat M)
              r := by
    refine (Filter.eventually_all_finset _).mpr fun c _ ↦
      (Filter.eventually_all_finset _).mpr fun n _ ↦
      (Filter.eventually_all_finset _).mpr fun d _ ↦ uniform_nat fun F hF ↦ ?_
    obtain ⟨hFV, hFx⟩ := (mem_powersetIn hxV).mp hF
    by_cases hex : ∃ p ∈ 𝒞,
        ZFSet.pair (zfNat c) p ∈ ν ∧ p ⊆ p₀ ∧ ∀ k ∈ F, Free e p k
    · obtain ⟨p, hp, hcp, hpp, hpF⟩ := hex
      filter_upwards [h (n+1) d p (ZFSet.pair_mem_prod.mp (hν.1.1 hcp)).2 hp hpp F hFV _ hFx hpF]
        with M hM p' _ hcp' _ _
      obtain rfl := (isFunction_of_isFunc hν.1).2 _ _ _ hcp hcp'
      exact hM
    · exact .of_forall fun M p hp h₁ h₂ h₃ ↦ (hex ⟨p, hp, h₁, h₂, h₃⟩).elim
  obtain ⟨M, hM⟩ := key.exists
  refine ⟨M, fun c hc p hp hcp hpp n hn F hF hFx hpF d hd t ht hdt ↦ ?_⟩
  obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp (show c ∈ zfNat (x+1) from hc)
  obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp (show n ∈ zfNat (x+1) from hn)
  obtain ⟨d, hd, rfl⟩ := mem_zfNat_nat_iff.mp (show d ∈ zfNat (x+1) from hd)
  exact hM c (Finset.mem_range.mpr (zfNat_mem_iff.mp hc)) n
    (Finset.mem_range.mpr (zfNat_mem_iff.mp hn)) d (Finset.mem_range.mpr (zfNat_mem_iff.mp hd)) F
    (mem_subsets ((mem_powersetIn hω).mp hF).1 hFx) p hp hcp hpp hpF t ht hdt

/-- Above each index, find a row of the tower and arbitrarily late cuts admitting the
specified bound before the next point of the row. For a rapid tower, every sufficiently
late point of this row is such a cut. -/
theorem exists_cuts {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (h : ∀ x : ℕ, ∃ M : ℕ, P (zfNat x) (zfNat M)) (hδ : δ ∈ aleph1In V) :
    ∃ j ∈ aleph1In V, (δ = j ∨ δ ∈ j) ∧
      ∃ C ∈ V, (∀ n : ℕ, ∃ x, n ≤ x ∧ zfNat x ∈ C) ∧
      (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair j (zfNat k) ∈ B →
        ZFSet.pair δ (zfNat k) ∈ B ∧ (mode = .rapid → zfNat k ∈ C)) ∧
      ∀ x : ℕ, zfNat x ∈ C → ∃ M : ℕ, P (zfNat x) (zfNat M) ∧
        ∀ y, x < y → ZFSet.pair j (zfNat y) ∈ B → M < y := by
  have hω := omega_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := P) hω hω hP fun x hx ↦ by
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨M, hM⟩ := h x
    exact ⟨_, zfNat_mem_omega M, hM⟩
  obtain ⟨i, hi, hig⟩ := S.tower.2.2.2.2 g hg hgf
  obtain ⟨j, hj, hδj, hij⟩ : ∃ j ∈ aleph1In V, (δ = j ∨ δ ∈ j) ∧ (i = j ∨ i ∈ j) := by
    rcases (ho.mem hi).mem_trichotomous (ho.mem hδ) with h | h | h
    · exact ⟨δ, hδ, .inl rfl, .inr h⟩
    · exact ⟨δ, hδ, .inl rfl, .inl h⟩
    · exact ⟨i, hi, .inr h, .inl rfl⟩
  have hsub {i} (hij : i = j ∨ i ∈ j) :
      ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair j (zfNat k) ∈ B → ZFSet.pair i (zfNat k) ∈ B := by
    rcases hij with rfl | hij
    · exact .of_forall fun _ h ↦ h
    · exact ev_iff.mp (S.tower.1 j hj i hij)
  let C := ZFSet.sep (fun x ↦ ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair i y ∈ B → x ∈ y →
    ∀ z ∈ ZFSet.omega.{u}, ZFSet.pair x z ∈ g → z ∈ y) ZFSet.omega
  have hiV := trans aleph1In_mem hi
  have hB := S.memB
  have hC : C ∈ V := sep_mem_of_definable (by zfdef) hω
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (hsub hij)
  let D := ZFSet.sep (fun x ↦ zfNat a ⊆ x) C
  have haV : zfNat.{u} a ∈ V := trans hω (zfNat_mem_omega a)
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) hC
  refine ⟨j, hj, hδj, D, hD, fun n ↦ ?_, ?_, fun x hx ↦ ?_⟩
  · obtain ⟨x, hx, hnx, hxg⟩ := S.tower.cuts hi hig _ (zfNat_mem_omega (max n a))
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
    have := zfNat_subset_iff.mp hnx
    exact ⟨x, by omega, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hx, hxg⟩,
      zfNat_subset_iff.mpr (by omega)⟩⟩
  · by_cases hmode : mode = .rapid
    · subst mode
      filter_upwards [hsub hδj, hsub hij, ev_iff.mp hig, Filter.eventually_ge_atTop a]
        with x hδ' hi' hx hax hxB
      exact ⟨hδ' hxB, fun _ ↦ ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr
        ⟨zfNat_mem_omega x, hx (hi' hxB)⟩, zfNat_subset_iff.mpr hax⟩⟩
    · filter_upwards [hsub hδj] with x hx hxB
      exact ⟨hx hxB, fun hm ↦ (hmode hm).elim⟩
  obtain ⟨hxC, hax⟩ := ZFSet.mem_sep.mp hx
  have hax := zfNat_subset_iff.mp hax
  have hxω := zfNat_mem_omega.{u} x
  obtain ⟨M, hM⟩ := mem_omega_iff.mp (apply_mem_codomain hgf hxω)
  refine ⟨M, hM ▸ hgs _ hxω, fun y hxy hyB ↦ ?_⟩
  exact zfNat_mem_iff.mp ((ZFSet.mem_sep.mp hxC).2 _ (zfNat_mem_omega y) (ha y (by omega) hyB)
    (zfNat_mem_iff.mpr hxy) _ (zfNat_mem_omega M) (hM ▸ pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hxω)))

omit S in
/-- On a rapid tower the bound fits between consecutive points of a row. -/
theorem exists_row (S : Setting V B A e Y) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 V P) (h : ∀ x : ℕ, ∃ M : ℕ, P (zfNat x) (zfNat M))
    (hδ : δ ∈ aleph1In V) :
    ∃ j ∈ aleph1In V, (δ = j ∨ δ ∈ j) ∧
      (∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair j (zfNat k) ∈ B → ZFSet.pair δ (zfNat k) ∈ B) ∧
      ∀ᶠ x : ℕ in Filter.atTop, ZFSet.pair j (zfNat x) ∈ B → ∃ M : ℕ, P (zfNat x) (zfNat M) ∧
        ∀ y, x < y → ZFSet.pair j (zfNat y) ∈ B → M < y := by
  obtain ⟨j, hj, hδj, _, _, _, he, hf⟩ := S.exists_cuts hP h hδ
  exact ⟨j, hj, hδj, he.mono fun _ h hB ↦ (h hB).1,
    he.mono fun x h hB ↦ hf x ((h hB).2 rfl)⟩

/-- The rows of the tower are infinite. -/
theorem exists_point {j : ZFSet.{u}} (hj : j ∈ aleph1In V) (n : ℕ) :
    ∃ k, n ≤ k ∧ ZFSet.pair j (zfNat k) ∈ B := by
  obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp (ev_iff.mp (S.tower.2.1 j hj))
  obtain ⟨k, hk, hak, hkA⟩ := S.tower.2.2.2.1 j hj _ (zfNat_mem_omega (max a n))
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have := zfNat_subset_iff.mp hak
  exact ⟨k, by omega, ha k (by omega) hkA⟩

omit S in
/-- The points of a row between two numbers. -/
theorem mem_segment {j : ZFSet.{u}} {a b k : ℕ} : zfNat k ∈ segment B j (zfNat a) (zfNat b) ↔
    ZFSet.pair j (zfNat k) ∈ B ∧ a ≤ k ∧ k ≤ b := by
  rw [segment, ZFSet.mem_sep, zfNat_subset_iff, zfNat_subset_iff]
  exact and_iff_right (zfNat_mem_omega k)

omit S in
/-- The points of a row up to a number are less than the next number. -/
theorem segment_subset {j : ZFSet.{u}} {a b : ℕ} :
    segment B j (zfNat a) (zfNat b) ⊆ zfNat (b+1) := by
  intro k hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hk).1
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (mem_segment.mp hk).2.2)

omit S in
/-- The part of a row between two numbers belongs to the model. -/
theorem segment_mem {j : ZFSet.{u}} (hB : B ∈ V) (hj : j ∈ V) (a b : ℕ) :
    segment B j (zfNat a) (zfNat b) ∈ powersetIn V ZFSet.omega.{u} := by
  have hω := omega_mem (M := V)
  have ha : zfNat.{u} a ∈ V := trans hω (zfNat_mem_omega a)
  have hb : zfNat.{u} b ∈ V := trans hω (zfNat_mem_omega b)
  exact (mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩

/-- The sequence of conditions of the construction. -/
private theorem exists_run (hm : Model V θ N)
    (hν : IsSurjection ZFSet.omega N ν) (hνV : ν ∈ V) (hEV : E ∈ V) (hR : R ∈ V)
    (h : ∀ n d : ℕ, ∀ r ∈ N, r ∈ 𝒞 → r ⊆ p₀ → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
      (∀ k ∈ F, Free e r k) → ∀ᶠ M : ℕ in Filter.atTop, ∀ t ∈ powersetIn V ZFSet.omega.{u},
        ZFSet.pair (zfNat d) t ∈ E → ∃ s ∈ 𝒞,
          Next V 𝒞 A B e R ν (Model.height V N) (zfNat n) r F t (zfNat M) s)
    (hguess : ∀ j ∈ aleph1In V, Guesses V A Y E j)
    (hp₀ : p₀ ∈ V) (hp : p ∈ 𝒞) (hpN : p ∈ N) (hpp : p ⊆ p₀) {m : ℕ}
    (hpm : ∀ k ∈ ZFSet.omega, ZFSet.pair (Model.height V N) k ∈ B → ¬Free e p k → k ∈ zfNat m) :
    ∃ j ∈ aleph1In V, (Model.height V N = j ∨ Model.height V N ∈ j) ∧
      ∃ t : ℕ → ZFSet.{u}, (∀ l ∈ j, ∃ n : ℕ, ∀ i k, n ≤ i → n ≤ k →
        ZFSet.pair l (zfNat k) ∈ A → (zfNat k ∈ t i ↔ l ∈ Y)) ∧
      ∃ f ∈ V, ∃ a : ℕ → ZFSet.{u}, ∃ b : ℕ → ℕ, a 0 = p ∧ StrictMono b ∧
        (∀ i x, (∃ y ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat i) (ZFSet.pair x y) ∈ f) ↔ x = a i) ∧
        (∀ k, b 0 ≤ k → ZFSet.pair j (zfNat k) ∈ B →
          ZFSet.pair (Model.height V N) (zfNat k) ∈ B) ∧
        ∀ i, a i ∈ 𝒞 ∧
          (mode = .rapid → size (segment B j (zfNat (b 0)) (zfNat (b i))) ≤ (i + 1 : ℕ)) ∧
          Next V 𝒞 A B e R ν (Model.height V N) (zfNat (i + 1)) (a i)
            (segment B j (zfNat (b 0)) (zfNat (b i))) (t i) (zfNat (b (i + 1))) (a (i + 1)) := by
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have hC := S.memC
  have hA := S.memA
  have hB := S.memB
  have h1 := aleph1In_mem (M := V)
  have hδ := hm.height_mem
  have hδV := trans h1 hδ
  have hh := definable_has S.meme
  have hfr := definable_free S.meme
  have h0 := hm.elem.1
  have hn1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  obtain ⟨j, hj, hδj, C, hCV, hcut, hjδ, hgap⟩ := S.exists_cuts (δ := Model.height V N)
    (P := MoveBound V 𝒞 A B e R ν E (Model.height V N) p₀)
    (by unfold MoveBound Next Follows Ev; zfdef [hh, hfr])
    (exists_bound hν h) hδ
  obtain ⟨g, hg, hgf, ⟨m₁, hgν⟩, htj⟩ := hguess j hj
  have hgi i : apply g (zfNat i) ∈ powersetIn V ZFSet.omega :=
    apply_mem_codomain hgf (zfNat_mem_omega i)
  have hgu {i t} : ZFSet.pair (zfNat i) t ∈ g ↔ t = apply g (zfNat i) := by
    have hp := pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega i)
    exact ⟨fun h ↦ (isFunction_of_isFunc hgf).2 _ _ _ h hp, fun h ↦ h ▸ hp⟩
  have hjV := trans h1 hj
  obtain ⟨c₀, hc₀, hcp⟩ := hν.2 p hpN
  obtain ⟨c₀, rfl⟩ := mem_omega_iff.mp hc₀
  obtain ⟨a₀, ha₀⟩ := Filter.eventually_atTop.mp hjδ
  obtain ⟨β₀, hβ₀, hβB⟩ := hcut (max a₀ (max c₀ (max m m₁)))
  have hβV : zfNat.{u} β₀ ∈ V := trans hω (zfNat_mem_omega _)
  let Rel n a b a' b' := (∃ F ∈ powersetIn V ZFSet.omega.{u}, (∀ y ∈ ZFSet.omega.{u}, y ∈ F ↔
      ZFSet.pair j y ∈ B ∧ zfNat β₀ ⊆ y ∧ y ⊆ b) ∧
      ∃ t ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair n t ∈ g ∧
        Next V 𝒞 A B e R ν (Model.height V N) (insert n n) a F t b' a') ∧
    b ∈ b' ∧ b' ∈ C ∧ ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair j y ∈ B → b ∈ y →
      Free e a' y ∧ (y ∈ C → b' ⊆ y)
  have hRel : DefinablePred V (fun ρ ↦ Rel (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
    unfold Rel Next Follows Ev; zfdef [hh, hfr]
  obtain ⟨f, hf, hff, a, b, ha0, hb0, hab, hstep⟩ :=
    partial_sequence hC hω hp (zfNat_mem_omega β₀) hRel
  have hmem i := ZFSet.pair_mem_prod.mp (hab i ▸ apply_mem_codomain hff (zfNat_mem_omega i))
  choose β hβ using fun i ↦ mem_omega_iff.mp (hmem i).2
  have hβ0 : β 0 = β₀ := zfNat_injective ((hβ 0).symm.trans hb0)
  have hseg {F : ZFSet.{u}} {n : ℕ} (hF : F ∈ powersetIn V ZFSet.omega.{u})
      (h : ∀ y ∈ ZFSet.omega.{u}, y ∈ F ↔ ZFSet.pair j y ∈ B ∧ zfNat β₀ ⊆ y ∧ y ⊆ zfNat n) :
      F = segment B j (zfNat β₀) (zfNat n) := by
    refine ZFSet.ext fun y ↦ ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
    · have hyω := ((mem_powersetIn hω).mp hF).2 hy
      exact ZFSet.mem_sep.mpr ⟨hyω, (h y hyω).mp hy⟩
    · exact (h y (ZFSet.mem_sep.mp hy).1).mpr (ZFSet.mem_sep.mp hy).2
  have hsV n := segment_mem hB hjV β₀ n
  -- the relation in terms of numbers
  have hrel i : Rel (zfNat i) (a i) (b i) (a (i + 1)) (b (i + 1)) →
      Next V 𝒞 A B e R ν (Model.height V N) (zfNat (i + 1)) (a i)
        (segment B j (zfNat β₀) (zfNat (β i))) (apply g (zfNat i)) (zfNat (β (i + 1)))
        (a (i + 1)) ∧ β i < β (i + 1) ∧
      zfNat (β (i + 1)) ∈ C ∧ ∀ y, ZFSet.pair j (zfNat y) ∈ B → β i < y →
        Free e (a (i + 1)) (zfNat y) ∧ (zfNat y ∈ C → β (i + 1) ≤ y) := by
    rintro ⟨⟨F, hF, hFs, t, -, hgt, hN⟩, h₁, h₂, h₃⟩
    rw [hβ i] at hFs h₁ h₃
    rw [hβ (i + 1)] at hN h₁ h₂ h₃
    rw [hseg hF hFs, hgu.mp hgt] at hN
    refine ⟨hN, zfNat_mem_iff.mp h₁, h₂, fun y hy hlt ↦ ?_⟩
    obtain ⟨hf, hmin⟩ := h₃ _ (zfNat_mem_omega y) hy (zfNat_mem_iff.mpr hlt)
    exact ⟨hf, fun h ↦ zfNat_subset_iff.mp (hmin h)⟩
  let Inv i := a i ⊆ p₀ ∧ zfNat (β i) ∈ C ∧ β₀ ≤ β i ∧ i ≤ β i ∧
    (∃ c ≤ β i, ZFSet.pair (zfNat c) (a i) ∈ ν) ∧
    (∀ k ∈ segment B j (zfNat β₀) (zfNat (β i)), Free e (a i) k) ∧
    (mode = .rapid → size (segment B j (zfNat β₀) (zfNat (β i))) ≤ (i + 1 : ℕ))
  have hmove i (hi : Inv i) : Rel (zfNat i) (a i) (b i) (a (i + 1)) (b (i + 1)) := by
    obtain ⟨h₁, h₂, h₃, h₄, ⟨c, hc, h₅⟩, h₆, -⟩ := hi
    refine hstep i ?_
    obtain ⟨M, hM, hgap⟩ := hgap (β i) h₂
    -- Pass the bound using the earliest available cut. The whole intervening
    -- batch of points of the row stays free for later moves.
    have hex := hcut (max (β i + 1) M)
    classical
    obtain ⟨hy, hyB⟩ := Nat.find_spec hex
    obtain ⟨d, hd, hdg⟩ := hgν i
    obtain ⟨r, hr, hN⟩ := hM _ (show zfNat c ∈ zfNat (β i + 1) from zfNat_mem_iff.mpr (by omega))
      (a i) (hmem i).1 h₅ h₁ _ (show zfNat i ∈ zfNat (β i + 1) from zfNat_mem_iff.mpr (by omega))
      _ (hsV (β i)) segment_subset h₆ _
      (show zfNat d ∈ zfNat (β i + 1) from zfNat_mem_iff.mpr (by omega)) _ (hgi i) hdg
    refine ⟨r, hr, zfNat (Nat.find hex), zfNat_mem_omega _, ⟨_, hsV (β i), fun y hyω ↦ ?_, _, hgi i,
      hgu.mpr rfl, hN.mono (zfNat_subset_iff.mpr (le_of_max_le_right hy))⟩, ?_, hyB,
      fun y hyω hyB hlt ↦ ?_⟩
    · rw [hβ i]
      exact ZFSet.mem_sep.trans (and_iff_right hyω)
    · rw [hβ i]; exact zfNat_mem_iff.mpr (le_of_max_le_left hy)
    · obtain ⟨y, rfl⟩ := mem_omega_iff.mp hyω
      rw [hβ i] at hlt
      have hlt := zfNat_mem_iff.mp hlt
      have hMy := hgap y hlt hyB
      refine ⟨?_, fun h ↦ zfNat_subset_iff.mpr (Nat.find_min' hex ⟨max_le hlt hMy.le, h⟩)⟩
      by_contra hf
      exact (not_lt_of_gt hMy) (zfNat_mem_iff.mp
        (hN.2.2.1 _ (zfNat_mem_omega _) (ha₀ y (by omega) hyB).1 hf).1)
  have hinv i : Inv i := by
    induction i with
    | zero =>
      unfold Inv
      rw [hβ0, ha0]
      have hone {k} (hk : k ∈ segment B j (zfNat β₀) (zfNat β₀)) : k = zfNat β₀ := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hk).1
        have := (mem_segment.mp hk).2
        rw [show k = β₀ by omega]
      refine ⟨hpp, hβB, le_rfl, Nat.zero_le _, ⟨c₀, by omega, hcp⟩, fun k hk ↦ ?_, ?_⟩
      · obtain rfl := hone hk
        by_contra hfree
        have := zfNat_mem_iff.mp (hpm _ (zfNat_mem_omega _)
          (ha₀ β₀ (by omega) (mem_segment.mp hk).1).1 hfree)
        omega
      · intro
        exact (Set.encard_le_one_iff.mpr fun _ _ hx hy ↦ (hone hx).trans (hone hy).symm).trans
          (by simp)
    | succ i ih =>
      obtain ⟨⟨⟨h₁, h₂, -⟩, -, -, c, hc, h₄⟩, hlt, hB', hmin⟩ := hrel i (hmove i ih)
      obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp hc
      obtain ⟨g₁, g₂, g₃, g₄, -, g₆, g₇⟩ := ih
      have hcase {k} (hk : k ∈ segment B j (zfNat β₀) (zfNat (β (i + 1)))) :
          k ∈ segment B j (zfNat β₀) (zfNat (β i)) ∨
          Free e (a (i + 1)) k ∧ (mode = .rapid → k = zfNat (β (i + 1))) := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hk).1
        obtain ⟨hkB, hk₀, hk₁⟩ := mem_segment.mp hk
        rcases le_or_gt k (β i) with hle | hgt
        · exact .inl (mem_segment.mpr ⟨hkB, hk₀, hle⟩)
        · obtain ⟨hf, hle⟩ := hmin k hkB hgt
          exact .inr ⟨hf, fun h ↦ congrArg zfNat (le_antisymm hk₁
            (hle ((ha₀ k (by omega) hkB).2 h)))⟩
      refine ⟨fun _ h ↦ g₁ (h₁ h), hB', by omega, by omega, ⟨c, (zfNat_mem_iff.mp hc).le, h₄⟩,
        fun k hk ↦ (hcase hk).elim (h₂ k) And.left, fun hmode ↦ ?_⟩
      · refine (Set.encard_le_encard (t := insert (zfNat (β (i + 1)))
          {k | k ∈ segment B j (zfNat β₀) (zfNat (β i))})
          fun k hk ↦ ((hcase hk).imp_right fun h ↦ h.2 hmode).symm).trans
          ((Set.encard_insert_le _ _).trans ?_)
        rw [Nat.cast_add _ 1]
        exact add_le_add (g₇ hmode) (by simp)
  refine ⟨j, hj, hδj, fun i ↦ apply g (zfNat i), htj, f, hf, a, β, ha0,
    strictMono_nat_of_lt_succ fun i ↦
    (hrel i (hmove i (hinv i))).2.1, fun i x ↦ ?_, fun k hk ↦ ?_, fun i ↦ ?_⟩
  · have hfi : ZFSet.pair (zfNat i) (ZFSet.pair (a i) (b i)) ∈ f := hab i ▸ pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)
    constructor
    · rintro ⟨y, -, hy⟩
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hff).2 _ _ _ hy hfi)).1
    · rintro rfl
      exact ⟨_, (hmem i).2, hfi⟩
  · exact fun hkB ↦ (ha₀ k (by omega) hkB).1
  · rw [hβ0]
    exact ⟨(hmem i).1, (hinv i).2.2.2.2.2.2, (hrel i (hmove i (hinv i))).1⟩

/-- The intersection of the conditions of the construction is a condition. -/
private theorem limit_mem {j q : ZFSet.{u}} {t : ℕ → ZFSet.{u}}
    (hj : j ∈ aleph1In V) (hδ : δ ∈ aleph1In V)
    {a : ℕ → ZFSet.{u}} {b : ℕ → ℕ} (hqV : q ∈ V)
    (hq : ∀ s, s ∈ q ↔ s ∈ rndBinSeqs.{u} ∧ ∀ i, s ∈ a i) (ha : ∀ i, a i ∈ 𝒞)
    (hanti : Antitone a) (hb : StrictMono b)
    (hfree : ∀ i, ∀ k ∈ segment B j (zfNat (b 0)) (zfNat (b i)), Free e (a (i + 1)) k)
    (hfol : ∀ i, ∀ k : ℕ, ZFSet.pair δ (zfNat k) ∈ B → ¬Free e (a (i + 1)) (zfNat k) →
      Free e (a i) (zfNat k) → Follows e (a (i + 1)) (t i) (zfNat k))
    (hdec : ∀ l ∈ δ, ∃ i, ∀ᶠ k : ℕ in Filter.atTop, ZFSet.pair l (zfNat k) ∈ A →
      ¬Free e (a i) (zfNat k))
    (ht : ∀ l ∈ j, ∃ n : ℕ, ∀ i k, n ≤ i → n ≤ k → ZFSet.pair l (zfNat k) ∈ A →
      (zfNat k ∈ t i ↔ l ∈ Y)) : q ∈ 𝒞 := by
  -- Values which appear late are right on the rows above `δ`.
  have hright {l : ZFSet.{u}} {n k : ℕ} (hkB : ZFSet.pair δ (zfNat k) ∈ B)
      (h₀ : (l ∈ Y → ¬Has e (a n) (zfNat k) ∅) ∧ (l ∉ Y → ¬Has e (a n) (zfNat k) (zfNat 1)))
      (h₁ : ∀ i, n ≤ i → (zfNat k ∈ t i ↔ l ∈ Y)) (i : ℕ) :
      (l ∈ Y → ¬Has e (a i) (zfNat k) ∅) ∧ (l ∉ Y → ¬Has e (a i) (zfNat k) (zfNat 1)) := by
    have hkω := zfNat_mem_omega.{u} k
    rcases le_total i n with hin | hin
    · exact ⟨fun hy h ↦ h₀.1 hy (h.mono (hanti hin)), fun hy h ↦ h₀.2 hy (h.mono (hanti hin))⟩
    induction i, hin using Nat.le_induction with
    | base => exact h₀
    | succ i hni ih =>
      by_cases hki : Free e (a (i + 1)) (zfNat k)
      · exact ⟨fun _ ↦ hki _ empty_mem_zfNat_two, fun _ ↦ hki _ zfNat_one_mem_two⟩
      by_cases hf : Free e (a i) (zfNat k)
      · obtain ⟨h₂, h₃⟩ := hfol i k hkB hki hf
        exact ⟨fun hy h ↦ S.coding.single (ha _) hkω h (h₂ ((h₁ i hni).mpr hy)),
          fun hy h ↦ S.coding.single (ha _) hkω (h₃ fun h' ↦ hy ((h₁ i hni).mp h')) h⟩
      · rcases not_free.mp hf with hv | hv
        · exact ⟨fun hy _ ↦ ih.1 hy hv,
            fun _ h ↦ S.coding.single (ha _) hkω (hv.mono (hanti i.le_succ)) h⟩
        · exact ⟨fun _ h ↦ S.coding.single (ha _) hkω h (hv.mono (hanti i.le_succ)),
            fun hy _ ↦ ih.2 hy hv⟩
  have hqfree (k : ℕ) (hk : b 0 ≤ k) (hkB : ZFSet.pair j (zfNat k) ∈ B) :
      Free e q (zfNat k) := by
    intro c hc h
    obtain ⟨i, h⟩ := h.of_limit hq
    have hle : k ≤ b (max i k) := (le_max_right i k).trans hb.le_apply
    exact hfree (max i k) _ (mem_segment.mpr ⟨hkB, hk, hle⟩) c hc
      (h.mono (hanti ((le_max_left i k).trans (Nat.le_succ _))))
  refine S.coding.mem_of_limit hqV hq ha hanti hj (Filter.eventually_atTop.mpr ⟨b 0, hqfree⟩) hdec
    fun _ l hlj hlδ ↦ ev_iff.mpr ?_
  have hl := isOrdinal_aleph1In.isTransitive _ hj hlj
  obtain ⟨n, hn⟩ := ht l hlj
  filter_upwards [S.coding.row_mono_of_notMem hl hδ hlδ, ev_iff.mp (S.tower.2.1 l hl),
    Filter.eventually_ge_atTop n, ev_iff.mp ((S.mem_iff.mp (ha n)).2.2.2.2.2 l hl)]
    with k h₁ h₂ hnk h₃ hkA
  have h := hright (h₁ (h₂ hkA)) (h₃ hkA) fun i hi ↦ hn i k hi hnk hkA
  exact ⟨fun hy h' ↦ let ⟨i, h'⟩ := h'.of_limit hq; (h i).1 hy h',
    fun hy h' ↦ let ⟨i, h'⟩ := h'.of_limit hq; (h i).2 hy h'⟩

omit S in
/-- Rapid towers permit the bound of one additional reserved point per move. -/
def width (d : GapDemand) (F : ZFSet.{u}) (n : ℕ) : Prop :=
  match d with
  | .rapid => size F ≤ n
  | .unbounded => True

omit S in
private theorem width_of_rapid {n : ℕ} (h : mode = .rapid → size F ≤ n) : width mode F n := by
  cases mode
  · exact h rfl
  · trivial

/-- **Fusion.** Countably many requirements which can be met inside the submodel can be met by a
single condition `q`. For each `n` there are a finite set `F` and a condition `r`
of the submodel, weaker than `q`, such that every extension of `r` defined on `F` meets the `n`-th
requirement. The hypothesis is that for each enumeration `ν` of the submodel there is a relation `E`
between numbers and sets of values such that the extension step is possible for all sets of values
permitted by `E`, and the permitted sets guess the values on countably many rows. -/
theorem fusion_of_next (hm : Model V θ N) (hR : R ∈ V)
    (hp : p ∈ 𝒞) (hpN : p ∈ N)
    (h : ∀ ν ∈ V, IsSurjection ZFSet.omega N ν → ∃ E ∈ V,
      (∀ n d : ℕ, ∀ r ∈ N, r ∈ 𝒞 → r ⊆ p → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
        (∀ k ∈ F, Free e r k) → ∀ᶠ M : ℕ in Filter.atTop, ∀ t ∈ powersetIn V ZFSet.omega.{u},
          ZFSet.pair (zfNat d) t ∈ E → ∃ s ∈ 𝒞,
            Next V 𝒞 A B e R ν (Model.height V N) (zfNat n) r F t (zfNat M) s) ∧
      ∀ j ∈ aleph1In V, Guesses V A Y E j) :
    ∃ q ∈ 𝒞, q ⊆ p ∧ ∀ n : ℕ, ∃ F ∈ V, ∃ m : ℕ, F ⊆ zfNat m ∧ width mode F n ∧
      ∃ r ∈ N, r ∈ 𝒞 ∧ q ⊆ r ∧ (∀ k ∈ F, Free e r k) ∧
        ∀ s ∈ 𝒞, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair (zfNat n) s ∈ R := by
  have hω := omega_mem (M := V)
  have hC := S.memC
  have hpV := trans hC hp
  obtain ⟨ν, hνV, hν⟩ := ((isCountableIn_iff_empty_or_surj hm.elem.1).mp hm.elem.2.1).resolve_left
    fun h ↦ ZFSet.notMem_empty p (h ▸ hpN)
  have hE : (∅ : ZFSet.{u}) ∈ V := TransitiveModel.empty_mem _
  have hE' {P : ZFSet.{u} → Prop} : ∀ k ∈ (∅ : ZFSet.{u}), P k :=
    fun k hk ↦ (ZFSet.notMem_empty k hk).elim
  have hE0 : (∅ : ZFSet.{u}) ⊆ zfNat 0 := fun k hk ↦ (ZFSet.notMem_empty k hk).elim
  obtain ⟨E, hEV, hnext, hguess⟩ := h ν hνV hν
  obtain ⟨g, -, hgf, ⟨m₁, hg⟩, -⟩ := hguess ∅ (omega_subset_alephNatIn 1 ZFSet.omega_zero)
  obtain ⟨d, -, hd⟩ := hg 0
  obtain ⟨m, hstart⟩ := (hnext 0 d p hpN hp (fun _ h ↦ h) ∅ hE 0 hE0 hE').exists
  obtain ⟨p₁, hp₁, ⟨hp₁p, -, hp₁R⟩, hp₁l, hp₁m, c, -, hc⟩ :=
    hstart _ (apply_mem_codomain hgf (zfNat_mem_omega 0)) hd
  have hνN {c x} (h : ZFSet.pair c x ∈ ν) : x ∈ N := (ZFSet.pair_mem_prod.mp (hν.1.1 h)).2
  obtain ⟨j, hj, -, t, htj, f, hf, a, b, ha0, hb, haf, hrow, hrun⟩ := S.exists_run hm hν
    hνV hEV hR hnext hguess hpV hp₁ (hνN hc) hp₁p fun k hk hkB hkp ↦ (hp₁m k hk hkB hkp).1
  have hanti : Antitone a := antitone_nat_of_succ_le fun i ↦ (hrun i).2.2.1.1
  let P s := ∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ 𝒞, ∀ y ∈ ZFSet.omega.{u},
    ZFSet.pair i (ZFSet.pair x y) ∈ f → s ∈ x
  have hq s : s ∈ ZFSet.sep P rndBinSeqs.{u} ↔ s ∈ rndBinSeqs.{u} ∧ ∀ i, s ∈ a i := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨fun h i ↦ ?_,
      fun h i hi x hx y hy hf ↦ ?_⟩)
    · obtain ⟨y, hy, hyf⟩ := (haf i (a i)).mpr rfl
      exact h _ (zfNat_mem_omega i) _ (hrun i).1 y hy hyf
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact (haf i x).mp ⟨y, hy, hf⟩ ▸ h i
  have hqV : ZFSet.sep P rndBinSeqs.{u} ∈ V :=
    sep_mem_of_definable (by unfold P; zfdef) rndBinSeqs_mem
  have hqa i : ZFSet.sep P rndBinSeqs.{u} ⊆ a i := fun s hs ↦ ((hq s).mp hs).2 i
  have hdec : ∀ l ∈ Model.height V N, ∃ i, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair l (zfNat k) ∈ A → ¬Free e (a i) (zfNat k) := by
    intro l hl
    obtain ⟨hlN, hl1⟩ := ZFSet.mem_inter.mp hl
    obtain ⟨n, hn, hnl⟩ := hν.2 l hlN
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    cases n with
    | zero => exact ⟨0, ha0 ▸ ev_iff.mp (hp₁l l hl1 hnl)⟩
    | succ n => exact ⟨n+1, ev_iff.mp ((hrun n).2.2.2.1 l hl1 hnl)⟩
  refine ⟨_, S.limit_mem hj hm.height_mem hqV hq (fun i ↦ (hrun i).1) hanti hb
    (fun i ↦ (hrun i).2.2.1.2.1)
    (fun i k hkB hk hf ↦ ((hrun i).2.2.2.2.1 _ (zfNat_mem_omega k) hkB hk).2 hf) hdec htj,
    fun s hs ↦ hp₁p (ha0 ▸ hqa 0 hs), fun n ↦ ?_⟩
  cases n with
  | zero =>
    refine ⟨∅, hE, 0, hE0, ?_, p₁, hνN hc, hp₁, ha0 ▸ hqa 0, hE', hp₁R⟩
    exact width_of_rapid fun _ ↦ (size_mono hE0).trans (size_zfNat 0).le
  | succ i =>
    obtain ⟨-, hsize, ⟨-, hf, hR'⟩, -, -, c', -, hc'⟩ := hrun i
    exact ⟨_, trans (powersetIn_mem hω) (segment_mem S.memB (trans aleph1In_mem hj) _ _),
      _, segment_subset, width_of_rapid hsize, _, hνN hc', (hrun (i + 1)).1, hqa _, hf, hR'⟩

omit S in
/-- A constant function. -/
private theorem isFunc_const {C c : ZFSet.{u}} (hc : c ∈ C) :
    ZFSet.IsFunc ZFSet.omega C (ZFSet.prod ZFSet.omega {c}) :=
  ⟨fun e he ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp he
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ hc⟩,
  fun x hx ↦ ⟨c, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩,
    fun _ hy ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩

/-- **Fusion for steps which are possible for all sets of values at once.** -/
theorem fusion_of_steps (hm : Model V θ N) (hR : R ∈ V)
    (hp : p ∈ 𝒞) (hpN : p ∈ N)
    (h : ∀ n : ℕ, ∀ r ∈ N, r ∈ 𝒞 → r ⊆ p → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
      (∀ k ∈ F, Free e r k) → StepAt V N 𝒞 A B e R (zfNat n) r F) :
    ∃ q ∈ 𝒞, q ⊆ p ∧ ∀ n : ℕ, ∃ F ∈ V, ∃ m : ℕ, F ⊆ zfNat m ∧ width mode F n ∧
      ∃ r ∈ N, r ∈ 𝒞 ∧ q ⊆ r ∧ (∀ k ∈ F, Free e r k) ∧
        ∀ s ∈ 𝒞, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair (zfNat n) s ∈ R := by
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  refine S.fusion_of_next hm hR hp hpN fun ν _ hν ↦ ⟨_, prod_mem hω hPω,
    fun n _ r hrN hr hrp F hF m hFm hfr ↦ (exists_next hm hν hrN n
      (h n r hrN hr hrp F hF m hFm hfr)).mono fun M hM t ht _ ↦ hM t ht, fun j hj ↦ ?_⟩
  obtain ⟨t, ht, htj⟩ := S.exists_guess hj
  have hf := isFunc_const ht
  have hc (i : ℕ) : apply (ZFSet.prod ZFSet.omega {t}) (zfNat.{u} i) = t :=
    apply_eq_of_mem (isFunction_of_isFunc hf)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, ZFSet.mem_singleton.mpr rfl⟩)
  refine ⟨_, prod_mem hω (singleton_mem (trans hPω ht)), hf, ⟨0, fun i ↦ ⟨0, Nat.zero_le _, ?_⟩⟩,
    fun l hl ↦ ?_⟩
  · rw [hc]
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, ht⟩
  · obtain ⟨n, hn⟩ := Filter.eventually_atTop.mp (htj l hl)
    exact ⟨n, fun i k _ hk ↦ (hc i).symm ▸ hn k hk⟩

/-- **Fusion for dense sets.** The fusion theorem applies to requirements which are met inside the
submodel by the conditions of a set which can be decided. -/
theorem fusion (hm : Model V θ N) (hcl : StepClosed V N 𝒞 A B e) (hR : R ∈ V)
    (hp : p ∈ 𝒞) (hpN : p ∈ N)
    (h : ∀ n : ℕ, ∀ r ∈ N, r ∈ 𝒞 → r ⊆ p → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
      (∀ k ∈ F, Free e r k) → Meets V N 𝒞 e R (zfNat n) r F) :
    ∃ q ∈ 𝒞, q ⊆ p ∧ ∀ n : ℕ, ∃ F ∈ V, ∃ m : ℕ, F ⊆ zfNat m ∧ width mode F n ∧
      ∃ r ∈ N, r ∈ 𝒞 ∧ q ⊆ r ∧ (∀ k ∈ F, Free e r k) ∧
        ∀ s ∈ 𝒞, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair (zfNat n) s ∈ R :=
  S.fusion_of_steps hm hR hp hpN fun n r hrN hr hrp F hF m hFm hfr l hl hlN ↦ by
    obtain ⟨D, hDN, hD, hDR, h'⟩ := h n r hrN hr hrp F hF m hFm hfr
    obtain ⟨m, hs⟩ := S.exists_step hm hcl hr hrN hD hDN hl hlN hF hFm h'
    refine ⟨m, fun t ht ↦ ?_⟩
    obtain ⟨s, hsN, hs, hsr, hsF, hsD, h₁, h₂⟩ := hs t ht
    exact ⟨s, hsN, hs, hsr, hsF, fun x hx hxs hxF ↦ hDR _ (hsD x hx hxs hxF), h₁, h₂⟩

end Setting

end TopologyByExample.Forcing.BoundedQSet
