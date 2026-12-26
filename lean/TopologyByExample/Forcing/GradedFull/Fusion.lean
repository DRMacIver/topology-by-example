/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Fusion
import all TopologyByExample.Forcing.BoundedQSet.Fusion
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.Internal.Selector
import Mathlib.Order.Filter.Finite

/-!
# Fusion of coding conditions with general steps

This is the fusion of `BoundedQSet.Fusion` for requirements which can be met inside the submodel
in any way. The step for a requirement is a hypothesis; the requirement need not contain a dense set
of the submodel. The proofs follow those for dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PPointLimit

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

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B A e Y p p₀ F θ N R ν : ZFSet.{u}}

namespace Setting

variable (S : Setting V B A e Y)

include S

omit S in
/-- The extension step gives the next condition, for all sets of values at once. -/
private theorem next_next (hm : Model V θ N)
    (hν : IsSurjection ZFSet.omega N ν) (hpN : p ∈ N) (n : ℕ)
    (h : StepAt V N (Cnd V B A e Y) A B e R (zfNat n) p F) :
    ∀ᶠ M : ℕ in Filter.atTop, ∀ t ∈ powersetIn V ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y,
      Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat n) p F t (zfNat M) r := by
  have hω := omega_mem (M := V)
  obtain ⟨l, hl, hlN, hln⟩ : ∃ l ∈ aleph1In V, l ∈ N ∧
      ∀ l' ∈ aleph1In V, ZFSet.pair (zfNat n) l' ∈ ν → l' = l := by
    by_cases hex : ∃ l ∈ aleph1In V, ZFSet.pair (zfNat n) l ∈ ν
    · obtain ⟨l, hl, hln⟩ := hex
      exact ⟨l, hl, (ZFSet.pair_mem_prod.mp (hν.1.1 hln)).2,
        fun l' _ h ↦ (isFunction_of_isFunc hν.1).2 _ _ _ h hln⟩
    · exact ⟨∅, omega_subset_alephNatIn 1 ZFSet.omega_zero, elemSubmodel_omega_subset hm.mem
        hm.regular hm.omega hm.elem.2.2 ⟨p, hpN⟩ ZFSet.omega_zero,
        fun l' hl' h ↦ (hex ⟨l', hl', h⟩).elim⟩
  obtain ⟨m, hstep⟩ := h l hl hlN
  have hmV : zfNat.{u} m ∈ V := trans hω (zfNat_mem_omega m)
  have key := uniform_nat (V := V) (m := m) (R := fun w M ↦ ∃ r ∈ Cnd V B A e Y,
    Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat n) p F w (zfNat M) r ∧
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
private theorem next_bound (hm : Model V θ N)
    (hν : IsSurjection ZFSet.omega N ν)
    (h : ∀ n : ℕ, ∀ p ∈ N, p ∈ Cnd V B A e Y → p ⊆ p₀ → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
      (∀ k ∈ F, Free e p k) → StepAt V N (Cnd V B A e Y) A B e R (zfNat n) p F) (x : ℕ) :
    ∃ M : ℕ, MoveBound V (Cnd V B A e Y) A B e R ν (Model.height V N) p₀ (zfNat x) (zfNat M) := by
  have hω := omega_mem (M := V)
  have hxV : zfNat.{u} (x+1) ∈ V := trans hω (zfNat_mem_omega _)
  have key : ∀ᶠ M : ℕ in Filter.atTop, ∀ c ∈ Finset.range (x+1), ∀ n ∈ Finset.range (x+1),
      ∀ F ∈ powersetIn V (zfNat.{u} (x+1)), ∀ p ∈ Cnd V B A e Y, ZFSet.pair (zfNat c) p ∈ ν →
        p ⊆ p₀ → (∀ k ∈ F, Free e p k) → ∀ t ∈ powersetIn V ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y,
          Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat (n+1)) p F t (zfNat M) r := by
    refine (Filter.eventually_all_finset _).mpr fun c _ ↦
      (Filter.eventually_all_finset _).mpr fun n _ ↦ uniform_nat fun F hF ↦ ?_
    obtain ⟨hFV, hFx⟩ := (mem_powersetIn hxV).mp hF
    by_cases hex : ∃ p ∈ Cnd V B A e Y, ZFSet.pair (zfNat c) p ∈ ν ∧ p ⊆ p₀ ∧ ∀ k ∈ F, Free e p k
    · obtain ⟨p, hp, hcp, hpp, hpF⟩ := hex
      have hpN := (ZFSet.pair_mem_prod.mp (hν.1.1 hcp)).2
      filter_upwards [next_next hm hν hpN (n+1)
        (h _ p hpN hp hpp F hFV _ hFx hpF)] with M hM p' _ hcp' _ _
      obtain rfl := (isFunction_of_isFunc hν.1).2 _ _ _ hcp hcp'
      exact hM
    · exact .of_forall fun M p hp h₁ h₂ h₃ ↦ (hex ⟨p, hp, h₁, h₂, h₃⟩).elim
  obtain ⟨M, hM⟩ := key.exists
  refine ⟨M, fun c hc p hp hcp hpp n hn F hF hFx hpF ↦ ?_⟩
  obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp (show c ∈ zfNat (x+1) from hc)
  obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp (show n ∈ zfNat (x+1) from hn)
  exact hM c (Finset.mem_range.mpr (zfNat_mem_iff.mp hc)) n
    (Finset.mem_range.mpr (zfNat_mem_iff.mp hn)) F
    (mem_subsets ((mem_powersetIn hω).mp hF).1 hFx) p hp hcp hpp hpF

/-- The sequence of conditions of the construction. -/
private theorem next_run (hm : Model V θ N)
    (hν : IsSurjection ZFSet.omega N ν) (hνV : ν ∈ V) (hR : R ∈ V)
    (h : ∀ n : ℕ, ∀ p ∈ N, p ∈ Cnd V B A e Y → p ⊆ p₀ → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
      (∀ k ∈ F, Free e p k) → StepAt V N (Cnd V B A e Y) A B e R (zfNat n) p F)
    (hp₀ : p₀ ∈ V) (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N) (hpp : p ⊆ p₀) {m : ℕ}
    (hpm : ∀ k ∈ ZFSet.omega, ZFSet.pair (Model.height V N) k ∈ B → ¬Free e p k → k ∈ zfNat m) :
    ∃ j ∈ aleph1In V, (Model.height V N = j ∨ Model.height V N ∈ j) ∧
      ∃ t ∈ powersetIn V ZFSet.omega.{u}, (∀ l ∈ j, ∀ᶠ k : ℕ in Filter.atTop,
        ZFSet.pair l (zfNat k) ∈ A → (zfNat k ∈ t ↔ l ∈ Y)) ∧
      ∃ f ∈ V, ∃ a : ℕ → ZFSet.{u}, ∃ b : ℕ → ℕ, a 0 = p ∧ StrictMono b ∧
        (∀ i x, (∃ y ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat i) (ZFSet.pair x y) ∈ f) ↔ x = a i) ∧
        (∀ k, b 0 ≤ k → ZFSet.pair j (zfNat k) ∈ B →
          ZFSet.pair (Model.height V N) (zfNat k) ∈ B) ∧
        ∀ i, a i ∈ Cnd V B A e Y ∧ size (segment B j (zfNat (b 0)) (zfNat (b i))) ≤ (i + 1 : ℕ) ∧
          Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat (i+1)) (a i)
            (segment B j (zfNat (b 0)) (zfNat (b i))) t (zfNat (b (i+1))) (a (i+1)) := by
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
  obtain ⟨j, hj, hδj, hjδ, hgap⟩ := S.exists_row (δ := Model.height V N)
    (P := MoveBound V (Cnd V B A e Y) A B e R ν (Model.height V N) p₀)
    (by unfold MoveBound Next Follows Ev; zfdef [hh, hfr])
    (next_bound hm hν h) hδ
  obtain ⟨t, ht, htj⟩ := S.exists_guess hj
  have htV := trans hPω ht
  have hjV := trans h1 hj
  obtain ⟨c₀, hc₀, hcp⟩ := hν.2 p hpN
  obtain ⟨c₀, rfl⟩ := mem_omega_iff.mp hc₀
  obtain ⟨a₀, ha₀⟩ := Filter.eventually_atTop.mp (hjδ.and hgap)
  obtain ⟨β₀, hβ₀, hβB⟩ := S.exists_point hj (max a₀ (max c₀ m))
  have hβV : zfNat.{u} β₀ ∈ V := trans hω (zfNat_mem_omega _)
  let Rel n a b a' b' := (∃ F ∈ powersetIn V ZFSet.omega.{u}, (∀ y ∈ ZFSet.omega.{u}, y ∈ F ↔
      ZFSet.pair j y ∈ B ∧ zfNat β₀ ⊆ y ∧ y ⊆ b) ∧
      Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (insert n n) a F t b' a') ∧
    b ∈ b' ∧ ZFSet.pair j b' ∈ B ∧ ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair j y ∈ B → b ∈ y → b' ⊆ y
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
  have hrel i : Rel (zfNat i) (a i) (b i) (a (i+1)) (b (i+1)) →
      Next V (Cnd V B A e Y) A B e R ν (Model.height V N) (zfNat (i+1)) (a i)
        (segment B j (zfNat β₀) (zfNat (β i))) t (zfNat (β (i+1))) (a (i+1)) ∧ β i < β (i+1) ∧
      ZFSet.pair j (zfNat (β (i+1))) ∈ B ∧
        ∀ y, ZFSet.pair j (zfNat y) ∈ B → β i < y → β (i+1) ≤ y := by
    rintro ⟨⟨F, hF, hFs, hN⟩, h₁, h₂, h₃⟩
    rw [hβ i] at hFs h₁ h₃
    rw [hβ (i+1)] at hN h₁ h₂ h₃
    rw [hseg hF hFs] at hN
    exact ⟨hN, zfNat_mem_iff.mp h₁, h₂, fun y hy hlt ↦ zfNat_subset_iff.mp
      (h₃ _ (zfNat_mem_omega y) hy (zfNat_mem_iff.mpr hlt))⟩
  let Inv i := a i ⊆ p₀ ∧ ZFSet.pair j (zfNat (β i)) ∈ B ∧ β₀ ≤ β i ∧ i ≤ β i ∧
    (∃ c ≤ β i, ZFSet.pair (zfNat c) (a i) ∈ ν) ∧
    (∀ k ∈ segment B j (zfNat β₀) (zfNat (β i)), Free e (a i) k) ∧
    size (segment B j (zfNat β₀) (zfNat (β i))) ≤ (i + 1 : ℕ)
  have hmove i (hi : Inv i) : Rel (zfNat i) (a i) (b i) (a (i+1)) (b (i+1)) := by
    obtain ⟨h₁, h₂, h₃, h₄, ⟨c, hc, h₅⟩, h₆, -⟩ := hi
    refine hstep i ?_
    obtain ⟨M, hM, hgap⟩ := (ha₀ (β i) (by omega)).2 h₂
    have hex : ∃ y, β i < y ∧ ZFSet.pair j (zfNat y) ∈ B := by
      obtain ⟨y, hy, hyB⟩ := S.exists_point hj (β i + 1)
      exact ⟨y, hy, hyB⟩
    classical
    obtain ⟨hy, hyB⟩ := Nat.find_spec hex
    obtain ⟨r, hr, hN⟩ := hM _ (show zfNat c ∈ zfNat (β i + 1) from zfNat_mem_iff.mpr (by omega))
      (a i) (hmem i).1 h₅ h₁ _ (show zfNat i ∈ zfNat (β i + 1) from zfNat_mem_iff.mpr (by omega))
      _ (hsV (β i)) segment_subset h₆ t ht
    refine ⟨r, hr, zfNat (Nat.find hex), zfNat_mem_omega _, ⟨_, hsV (β i), fun y hyω ↦ ?_,
      hN.mono (zfNat_subset_iff.mpr (hgap _ hy hyB).le)⟩, ?_, hyB, fun y hyω hyB hlt ↦ ?_⟩
    · rw [hβ i]
      exact ZFSet.mem_sep.trans (and_iff_right hyω)
    · rw [hβ i]; exact zfNat_mem_iff.mpr hy
    · obtain ⟨y, rfl⟩ := mem_omega_iff.mp hyω
      rw [hβ i] at hlt
      exact zfNat_subset_iff.mpr (Nat.find_min' hex ⟨zfNat_mem_iff.mp hlt, hyB⟩)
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
        have := zfNat_mem_iff.mp (hpm _ (zfNat_mem_omega _) ((ha₀ β₀ (by omega)).1 hβB) hfree)
        omega
      · exact (Set.encard_le_one_iff.mpr fun x y hx hy ↦ (hone hx).trans (hone hy).symm).trans
          (by simp)
    | succ i ih =>
      obtain ⟨⟨⟨h₁, h₂, -⟩, -, h₃, c, hc, h₄⟩, hlt, hB', hmin⟩ := hrel i (hmove i ih)
      obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp hc
      obtain ⟨g₁, g₂, g₃, g₄, -, g₆, g₇⟩ := ih
      have hcase {k} (hk : k ∈ segment B j (zfNat β₀) (zfNat (β (i+1)))) :
          k ∈ segment B j (zfNat β₀) (zfNat (β i)) ∨ k = zfNat (β (i+1)) := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hk).1
        obtain ⟨hkB, hk₀, hk₁⟩ := mem_segment.mp hk
        rcases le_or_gt k (β i) with hle | hgt
        · exact .inl (mem_segment.mpr ⟨hkB, hk₀, hle⟩)
        · exact .inr (congrArg zfNat (le_antisymm hk₁ (hmin k hkB hgt)))
      refine ⟨fun _ h ↦ g₁ (h₁ h), hB', by omega, by omega, ⟨c, (zfNat_mem_iff.mp hc).le, h₄⟩,
        fun k hk ↦ ?_, ?_⟩
      · rcases hcase hk with hk | rfl
        · exact h₂ k hk
        · by_contra hfree
          have := (h₃ _ (zfNat_mem_omega _) ((ha₀ _ (by omega)).1 hB') hfree).1
          exact absurd (zfNat_mem_iff.mp this) (lt_irrefl _)
      · refine (Set.encard_le_encard (t := insert (zfNat (β (i+1)))
          {k | k ∈ segment B j (zfNat β₀) (zfNat (β i))}) fun k hk ↦ (hcase hk).symm).trans
          ((Set.encard_insert_le _ _).trans ?_)
        rw [Nat.cast_add _ 1]
        exact add_le_add g₇ (by simp)
  refine ⟨j, hj, hδj, t, ht, htj, f, hf, a, β, ha0, strictMono_nat_of_lt_succ fun i ↦
    (hrel i (hmove i (hinv i))).2.1, fun i x ↦ ?_, fun k hk ↦ ?_, fun i ↦ ?_⟩
  · have hfi : ZFSet.pair (zfNat i) (ZFSet.pair (a i) (b i)) ∈ f := hab i ▸ pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega i)
    constructor
    · rintro ⟨y, -, hy⟩
      exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hff).2 _ _ _ hy hfi)).1
    · rintro rfl
      exact ⟨_, (hmem i).2, hfi⟩
  · exact (ha₀ k (by omega)).1
  · rw [hβ0]
    exact ⟨(hmem i).1, (hinv i).2.2.2.2.2.2, (hrel i (hmove i (hinv i))).1⟩

/-- **Fusion.** Countably many requirements which can be met inside the submodel can be met by a
single condition `q`: for each `n` there are a set `F` of at most `n` numbers and a condition `r`
of the submodel, weaker than `q`, such that every extension of `r` defined on `F` meets the `n`-th
requirement. -/
theorem fusion_of_steps (hm : Model V θ N) (hR : R ∈ V)
    (hp : p ∈ Cnd V B A e Y) (hpN : p ∈ N)
    (h : ∀ n : ℕ, ∀ r ∈ N, r ∈ Cnd V B A e Y → r ⊆ p → ∀ F ∈ V, ∀ m : ℕ, F ⊆ zfNat m →
      (∀ k ∈ F, Free e r k) → StepAt V N (Cnd V B A e Y) A B e R (zfNat n) r F) :
    ∃ q ∈ Cnd V B A e Y, q ⊆ p ∧ ∀ n : ℕ, ∃ F ∈ V, ∃ m : ℕ, F ⊆ zfNat m ∧ size F ≤ n ∧
      ∃ r ∈ N, r ∈ Cnd V B A e Y ∧ q ⊆ r ∧ (∀ k ∈ F, Free e r k) ∧
        ∀ s ∈ Cnd V B A e Y, s ⊆ r → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair (zfNat n) s ∈ R := by
  have hω := omega_mem (M := V)
  have hC := S.memC
  have hpV := trans hC hp
  obtain ⟨ν, hνV, hν⟩ := ((isCountableIn_iff_empty_or_surj hm.elem.1).mp hm.elem.2.1).resolve_left
    fun h ↦ ZFSet.notMem_empty p (h ▸ hpN)
  have hE : (∅ : ZFSet.{u}) ∈ V := TransitiveModel.empty_mem _
  have hE' {P : ZFSet.{u} → Prop} : ∀ k ∈ (∅ : ZFSet.{u}), P k :=
    fun k hk ↦ (ZFSet.notMem_empty k hk).elim
  have hE0 : (∅ : ZFSet.{u}) ⊆ zfNat 0 := fun k hk ↦ (ZFSet.notMem_empty k hk).elim
  obtain ⟨m, hstart⟩ := (next_next hm hν hpN 0
    (h 0 p hpN hp (fun _ h ↦ h) ∅ hE 0 hE0 hE')).exists
  obtain ⟨p₁, hp₁, ⟨hp₁p, -, hp₁R⟩, hp₁l, hp₁m, c, -, hc⟩ := hstart ∅
    ((mem_powersetIn hω).mpr ⟨hE, hE'⟩)
  have hνN {c x} (h : ZFSet.pair c x ∈ ν) : x ∈ N := (ZFSet.pair_mem_prod.mp (hν.1.1 h)).2
  obtain ⟨j, hj, -, t, -, htj, f, hf, a, b, ha0, hb, haf, hrow, hrun⟩ := S.next_run hm hν
    hνV hR h hpV hp₁ (hνN hc) hp₁p fun k hk hkB hkp ↦ (hp₁m k hk hkB hkp).1
  have hanti : Antitone a := antitone_nat_of_succ_le fun i ↦ (hrun i).2.2.1.1
  let P s := ∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ Cnd V B A e Y, ∀ y ∈ ZFSet.omega.{u},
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
    (m := m) (fun k hkB hk ↦ zfNat_mem_iff.mp (hp₁m _ (zfNat_mem_omega k) hkB (ha0 ▸ hk)).1)
    (fun i ↦ (hrun i).2.2.1.2.1)
    (fun i k hkB hk hf ↦ ((hrun i).2.2.2.2.1 _ (zfNat_mem_omega k) hkB hk).2 hf) hdec htj,
    fun s hs ↦ hp₁p (ha0 ▸ hqa 0 hs), fun n ↦ ?_⟩
  cases n with
  | zero =>
    refine ⟨∅, hE, 0, hE0, ?_, p₁, hνN hc, hp₁, ha0 ▸ hqa 0, hE', hp₁R⟩
    exact (size_mono hE0).trans (size_zfNat 0).le
  | succ i =>
    obtain ⟨-, hsize, ⟨-, hf, hR'⟩, -, -, c', -, hc'⟩ := hrun i
    exact ⟨_, trans (powersetIn_mem hω) (segment_mem S.memB (trans aleph1In_mem hj) _ _),
      _, segment_subset, hsize, _, hνN hc', (hrun (i+1)).1, hqa _, hf, hR'⟩

end Setting

end TopologyByExample.Forcing.BoundedQSet
