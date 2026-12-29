/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Iterate
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Names
import Mathlib.Computability.Primrec.Basic
import TopologyByExample.Forcing.TestSystems.Submodels

/-!
# Reading tables of tests with finite sections

Suppose each condition can be strengthened to leave at most `d m` values at the place
`(i, m)` for all `i ≤ m`. If `(m + 1) * d m` tests of order `m` can be merged at a new rate,
one test then bounds all these values. The sequence of bounds can be chosen in the
submodel, so every generic condition keeps the submodel good.

The Laver property gives this reading of every table with finite sections at width
`m + 1`. For individual systems of tests, localization at larger widths can suffice.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight PartitionForcing ProperPreservation RandomGuess
open CreatureQSet (exists_width_of_primrec)

/-! ### Few values -/

section Slalom

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {A W D p : ZFSet.{u}}

/-- If all the values read by a generic filter belong to a ground relation, one condition
in the filter forces this simultaneously at all places. -/
theorem _root_.TopologyByExample.Forcing.RandomGuess.Table.forces_subset
    {I S : ZFSet.{u}} {G : Set ZFSet.{u}} (hD : RandomGuess.Table Q I A W D)
    (hI : I ∈ M.carrier) (hA : A ∈ M.carrier) (hDM : D ∈ M.carrier) (hSM : S ∈ M.carrier)
    (hG : IsGeneric Q G) (hpG : p ∈ G)
    (hsub : ∀ s ∈ G, ∀ x a, ZFSet.pair s (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ S) :
    ∃ s ∈ G, Q.Le s p ∧ ∀ w x a, Q.Le w s → ZFSet.pair w (ZFSet.pair x a) ∈ D →
      ZFSet.pair x a ∈ S := by
  have hPM := Q.P_mem
  have hle := definable_le Q
  obtain ⟨s, hs, h | ⟨x, -, a, -, h, h'⟩, hsp⟩ := hG.meets_definable_denseBelow hpG
    (Q := fun s ↦ (∀ w ∈ Q.P, Q.Le w s → ∀ x ∈ I, ∀ a ∈ A,
    ZFSet.pair w (ZFSet.pair x a) ∈ D →
      ZFSet.pair x a ∈ S) ∨ ∃ x ∈ I, ∃ a ∈ A, ZFSet.pair s (ZFSet.pair x a) ∈ D ∧
        ZFSet.pair x a ∉ S) (by zfdef [hle]) fun v hv _ ↦ by
          by_cases h : ∀ w ∈ Q.P, Q.Le w v → ∀ x ∈ I, ∀ a ∈ A,
            ZFSet.pair w (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ S
          · exact ⟨v, hv, .refl hv, .inl h⟩
          · push Not at h
            obtain ⟨w, hw, hwv, x, hx, a, ha, h1, h2⟩ := h
            exact ⟨w, hw, hwv, .inr ⟨x, hx, a, ha, h1, h2⟩⟩
  · exact ⟨s, hs, hsp, fun w x a hw hd ↦
      h w hw.mem_left hw x (hD.mem hd).2.1 a (hD.mem hd).2.2 hd⟩
  · exact (h' (hsub _ hs _ _ h)).elim

private theorem primrec_left : Nat.Primrec fun n ↦ n.unpair.1 := .left

private theorem primrec_right : Nat.Primrec fun n ↦ n.unpair.2 := .right

private theorem primrec_sqrt : Nat.Primrec fun n ↦ n.sqrt + 1 :=
  Primrec.nat_iff.mp (Primrec.succ.comp Primrec.nat_sqrt)

private theorem sqrt_pair {e m : ℕ} (h : e ≤ m) : (Nat.pair e m).sqrt = m := by
  rw [Nat.pair]
  split_ifs with h'
  · exact Nat.sqrt_add_eq m (by omega)
  · obtain rfl : e = m := by omega
    rw [Nat.add_assoc]
    exact Nat.sqrt_add_eq e (by omega)

/-- **Few values.** Let the table have only finitely many small values at each place. Below each
condition there is one which leaves at most `m + 1` values at the places `(e, m)` with
`e ≤ m`. -/
theorem exists_slalom (hL : HasLaverProperty Q) (hA : A ∈ M.carrier) (hW : W ∈ M.carrier)
    (hD : RandomGuess.Table Q natPairs A W D) (hDM : D ∈ M.carrier)
    (hfin : ∀ e m : ℕ, {a | ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a ∈ W}.Finite)
    (hp : p ∈ Q.P) : ∃ s, Q.Le s p ∧ ∃ S ∈ M.carrier,
      (∀ e m : ℕ, e ≤ m →
        {a | ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a ∈ S}.encard ≤ (m + 1 : ℕ)) ∧
      S ⊆ W ∧ ∀ w x a, Q.Le w s → ZFSet.pair w (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ S := by
  obtain ⟨G, hG, hpG⟩ := exists_generic M Q hp
  obtain ⟨α, hα⟩ := exists_width_of_primrec (V := M.carrier) primrec_left
  obtain ⟨β, hβ⟩ := exists_width_of_primrec (V := M.carrier) primrec_right
  obtain ⟨κ, hκ⟩ := exists_width_of_primrec (V := M.carrier) primrec_sqrt
  have hαM := hα.mem
  have hβM := hβ.mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hg : natPairs ∈ M.carrier := prod_mem hω hω
  -- the place with a given number
  let At (n x : ZFSet.{u}) : Prop := ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
    ZFSet.pair n e ∈ α ∧ ZFSet.pair n m ∈ β ∧ x = ZFSet.pair e m
  have hAt {n : ℕ} {x} : At (zfNat n) x ↔
      x = ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2) := by
    constructor
    · rintro ⟨e, -, m, -, h1, h2, rfl⟩
      rw [hα.eq h1, hβ.eq h2]
    · rintro rfl
      exact ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, hα.val n, hβ.val n, rfl⟩
  let F := ZFSet.pairSep (fun n a ↦ ∃ x ∈ natPairs, At n x ∧ ZFSet.pair x a ∈ W) ZFSet.omega A
  have hFM : F ∈ M.carrier := pairSep_mem (by unfold At; zfdef) hω hA
  have hF {n : ℕ} {a} : ZFSet.pair (zfNat n) a ∈ F ↔ a ∈ A ∧
      ZFSet.pair (ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2)) a ∈ W := by
    constructor
    · intro h
      obtain ⟨_, -, _, ha, he, x, -, hx, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hAt.mp hx ▸ h⟩
    · rintro ⟨ha, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, a, ha, rfl, _,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, hAt.mpr rfl, h⟩
  -- the generic function
  have hsub : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  have hgen : genericSet Q G ∈ (M.extend Q hG).carrier :=
    genericSet_mem_genericExtension Q hG.toIsFilter
  let f := ZFSet.pairSep (fun n a ↦ ∃ x ∈ natPairs, At n x ∧ ∃ h ∈ genericSet Q G,
    ZFSet.pair h (ZFSet.pair x a) ∈ D) ZFSet.omega A
  have hfM : f ∈ (M.extend Q hG).carrier := by
    have h1 := hsub hαM
    have h2 := hsub hβM
    have h3 := hsub hDM
    have h4 := hsub hg
    exact pairSep_mem (by unfold At; zfdef) omega_mem (hsub hA)
  have hf {n : ℕ} {a} : ZFSet.pair (zfNat n) a ∈ f ↔ ∃ h ∈ G, ZFSet.pair h
      (ZFSet.pair (ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2)) a) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, x, -, hx, h, hh, h'⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h, (mem_genericSet hG.subset).mp hh, hAt.mp hx ▸ h'⟩
    · rintro ⟨h, hh, h'⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, a, (hD.mem h').2.2, rfl, _,
        (hD.mem h').2.1, hAt.mpr rfl, h, (mem_genericSet hG.subset).mpr hh, h'⟩
  have hfun : ZFSet.IsFunc ZFSet.omega A f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hx : ZFSet.pair (zfNat.{u} n.unpair.1) (zfNat n.unpair.2) ∈ natPairs :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩
      have hxM := trans hg hx
      obtain ⟨h, hh, ⟨a, ha, h'⟩, -⟩ := hG.meets_definable_denseBelow hpG
        (Q := fun h ↦ ∃ a ∈ A, ZFSet.pair h (ZFSet.pair (ZFSet.pair (zfNat n.unpair.1)
          (zfNat n.unpair.2)) a) ∈ D) (by zfdef) fun v hv _ ↦ by
            obtain ⟨w, a, h1, h2⟩ := hD.dense v hv _ hx
            exact ⟨w, h1.mem_left, h1, a, (hD.mem h2).2.2, h2⟩
      refine ⟨a, hf.mpr ⟨h, hh, h'⟩, fun b hb ↦ ?_⟩
      obtain ⟨t, ht, h''⟩ := hf.mp hb
      obtain ⟨w, -, h1, h2⟩ := hG.directed hh ht
      exact hD.unique (hD.down h2 h'') (hD.down h1 h')
  have hfF : f ⊆ F := fun z hz ↦ by
    obtain ⟨n, hn, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨h, -, h'⟩ := hf.mp hz
    exact hF.mpr ⟨ha, hD.small h'⟩
  obtain ⟨S', hS', hfS⟩ := hL G hG _ κ hκ (fun k ↦ ⟨k * k, fun n hn ↦ by
    have := Nat.le_sqrt.mpr hn
    omega⟩) (fun n ↦ by omega) A hA F hFM (fun z hz ↦ by
      obtain ⟨n, hn, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, ha⟩)
    (fun n ↦ (hfin _ _).subset fun a ha ↦ (hF.mp ha).2) f hfM hfun hfF
  have hSM' := hS'.mem
  let S := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ x ∈ natPairs, At n x ∧ ∃ a ∈ A,
    z = ZFSet.pair x a ∧
    ZFSet.pair n a ∈ S') W
  have hSM : S ∈ M.carrier := sep_mem_of_definable (by unfold At; zfdef) hW
  have hS {n : ℕ} {a} (h : ZFSet.pair (ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2)) a ∈ S) :
      ZFSet.pair (zfNat n) a ∈ S' := by
    obtain ⟨-, n', hn, x, -, hx, a', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hAt.mp hx] at h1
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
    have h4 : n = n' := by
      rw [← Nat.pair_unpair n, ← Nat.pair_unpair n', zfNat_injective h2, zfNat_injective h3]
    exact h4 ▸ h
  have hSi {n : ℕ} {a} (hW : ZFSet.pair (ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2)) a ∈ W)
      (ha : a ∈ A) (h : ZFSet.pair (zfNat n) a ∈ S') :
      ZFSet.pair (ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2)) a ∈ S :=
    ZFSet.mem_sep.mpr ⟨hW, _, zfNat_mem_omega n, _,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, hAt.mpr rfl, a, ha, rfl, h⟩
  have hcol {x a w} (h : ZFSet.pair w (ZFSet.pair x a) ∈ D) :
      ∃ n : ℕ, x = ZFSet.pair (zfNat n.unpair.1) (zfNat n.unpair.2) := by
    obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hD.mem h).2.1
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨Nat.pair e m, by simp⟩
  have hSW : S ⊆ W := ZFSet.sep_subset
  clear_value S
  obtain ⟨s, -, hsp, hs⟩ := hD.forces_subset hg hA hDM hSM hG hpG fun s hs x a h ↦ by
    obtain ⟨n, rfl⟩ := hcol h
    exact hSi (hD.small h) (hD.mem h).2.2 (hfS (hf.mpr ⟨s, hs, h⟩))
  refine ⟨s, hsp, S, hSM, fun e m hem ↦ ?_, hSW, hs⟩
  refine (Set.encard_le_encard (t := slice S' (Nat.pair e m)) fun a ha ↦ ?_).trans
    ((hS'.bound _).trans (by rw [sqrt_pair hem]))
  exact hS (n := Nat.pair e m) (by simpa using ha)

end Slalom

/-! ### Merging finitely many values -/

variable {d : ℕ → ℕ}

/-- Reading the lower triangle of tables rated in `R` at width `d`. -/
structure ReadsTables {M : CTM.{u}} (P : ForcingPoset M.carrier) (A R : ZFSet.{u})
    (d : ℕ → ℕ) : Prop where
  width : ∃ σ, Width M.carrier d σ
  read : ∀ {W D p}, A ∈ M.carrier → W ∈ M.carrier → Table P natPairs A W D →
    D ∈ M.carrier → Rated R W → p ∈ P.P → ∃ s, P.Le s p ∧ ∃ S ∈ M.carrier,
      (∀ e m : ℕ, e ≤ m →
        {a | ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a ∈ S}.encard ≤ d m) ∧
      S ⊆ W ∧ ∀ w x a, P.Le w s → ZFSet.pair w (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ S

/-- The rate `ρ` has finite sections, and `(m + 1) * d m` tests which are small of order `m` for `ρ`
have a common bound in the sense of `O` which is small of order `m` for another rate in `R`. -/
structure IsBounded (T : TestSystem.{u}) (R O ρ : ZFSet.{u}) (d : ℕ → ℕ := Nat.succ) : Prop where
  finite : ∀ m : ℕ, {a | ZFSet.pair (zfNat m) a ∈ ρ}.Finite
  merge : ∃ ρ' ∈ R, (∀ m : ℕ, ∃ b ∈ T.A, ZFSet.pair (zfNat m) b ∈ ρ') ∧ ∃ k : ℕ, ∀ m ≥ k,
    ∀ s : Set ZFSet.{u}, (∀ a ∈ s, a ∈ T.A ∧ ZFSet.pair (zfNat m) a ∈ ρ) →
      s.encard ≤ ((m + 1) * d m : ℕ) →
      ∃ b ∈ T.A, ZFSet.pair (zfNat m) b ∈ ρ' ∧ ∀ a ∈ s, ZFSet.pair a b ∈ O

/-- The set `b` is a function on the natural numbers with a rate in `R`, and almost all its values
bound the corresponding members of `Y`. -/
def Upper (A R O : ZFSet.{u}) (Y : ZFSet.{u} → ZFSet.{u} → Prop) (b : ZFSet.{u}) : Prop :=
  (∀ m ∈ ZFSet.omega, ∃ a ∈ A, ZFSet.pair m a ∈ b ∧ ∀ c ∈ A, ZFSet.pair m c ∈ b → c = a) ∧
  (∃ ρ ∈ R, ∀ m ∈ ZFSet.omega, ∀ a ∈ A, ZFSet.pair m a ∈ b → ZFSet.pair m a ∈ ρ) ∧
  ∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, m ∉ k → ∀ a ∈ A, Y m a → ∀ c ∈ A, ZFSet.pair m c ∈ b →
    ZFSet.pair a c ∈ O

/-- A uniform bound on the cardinality of a finite union. -/
theorem encard_values_le {α : Type*} {s : ℕ → Set α} {k : ℕ} (n : ℕ)
    (h : ∀ i < n, (s i).encard ≤ k) : {a | ∃ i < n, a ∈ s i}.encard ≤ (n * k : ℕ) := by
  have hs : {a | ∃ i < n, a ∈ s i} = ⋃ i ∈ Finset.range n, s i := by ext; simp
  rw [hs, Nat.cast_mul]
  simpa only [Finset.card_range] using encard_biUnion_le (Finset.range n) s (d := k)
    fun i hi ↦ h i (Finset.mem_range.mp hi)

section Merge

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : TestSystem.{u}}
  {R O N Y b ρ θ : ZFSet.{u}}

/-- Sets with small sections have an upper bound. -/
theorem exists_upper (hA : T.A ∈ V) (hR : R ∈ V) (hO : O ∈ V) (hρ : IsBounded T R O ρ d)
    (hY : Y ∈ V) (hYρ : ∀ m : ℕ, ∀ a, ZFSet.pair (zfNat m) a ∈ Y →
      a ∈ T.A ∧ ZFSet.pair (zfNat m) a ∈ ρ)
    (hs : ∀ m : ℕ, {a | ZFSet.pair (zfNat m) a ∈ Y}.encard ≤ ((m + 1) * d m : ℕ)) :
    ∃ b ∈ V, b ⊆ ZFSet.prod ZFSet.omega T.A ∧
      Upper T.A R O (fun m a ↦ ZFSet.pair m a ∈ Y) b := by
  obtain ⟨ρ', hρ', hne, k, hk⟩ := hρ.merge
  have hρV : ρ' ∈ V := trans hR hρ'
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hkV : zfNat.{u} k ∈ V := trans hω (zfNat_mem_omega k)
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable (M := V) (I := ZFSet.omega) (B := T.A)
    (P := fun m b ↦ ZFSet.pair m b ∈ ρ' ∧ (m ∉ zfNat k → ∀ a ∈ T.A, ZFSet.pair m a ∈ Y →
      ZFSet.pair a b ∈ O)) hω hA (by zfdef) fun m hm ↦ by
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        by_cases h : m < k
        · obtain ⟨b, hb, h'⟩ := hne m
          exact ⟨b, hb, h', fun h'' ↦ (h'' (zfNat_mem_iff.mpr h)).elim⟩
        · obtain ⟨b, hb, h', h''⟩ := hk m (by omega) _ (hYρ m) (hs m)
          exact ⟨b, hb, h', fun _ a _ ha ↦ h'' a ha⟩
  have hf := isFunction_of_isFunc hbf
  refine ⟨b, hb, hbf.1, fun m hm ↦ ⟨apply b m, apply_mem_codomain hbf hm, pair_apply_mem hf
    ((dom_eq_of_isFunc hbf).symm ▸ hm), fun c _ hc ↦ (apply_eq_of_mem hf hc).symm⟩,
    ⟨ρ', hρ', fun m hm a _ h ↦ ?_⟩, zfNat k, zfNat_mem_omega k, fun m hm hmk a ha haY c _ h ↦ ?_⟩
  · rw [← apply_eq_of_mem hf h]
    exact (hbs m hm).1
  · rw [← apply_eq_of_mem hf h]
    exact (hbs m hm).2 hmk a ha haY

/-- A good submodel avoids all tests which have an upper bound in it. -/
theorem avoid_of_upper (hm : Model V θ N) (hω : ZFSet.omega ∈ N) (hA : T.A ∈ N)
    (hg : GoodR T R N) (hup : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad)
    {Y : ZFSet.{u} → ZFSet.{u} → Prop} (hb : b ∈ N) (h : Upper T.A R O Y b) :
    ∃ k : ℕ, ∀ m ≥ k, ∀ a ∈ T.A, Y (zfNat m) a → a ∉ T.bad := by
  obtain ⟨hbf, ⟨ρ, hρ, hbρ⟩, k, hk, hY⟩ := h
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hgN : natPairs ∈ N := Model.prod_mem hm hω hω
  let g := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ x ∈ natPairs, ∃ a ∈ T.A,
    x = ZFSet.pair i m ∧ z = ZFSet.pair x a ∧ ZFSet.pair m a ∈ b) (ZFSet.prod natPairs T.A)
  have hgm : g ∈ N := sep_mem_model hm (Model.prod_mem hm hgN hA) (by bdef hne)
  have hgi {i m : ℕ} {a} : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a ∈ g ↔
      a ∈ T.A ∧ ZFSet.pair (zfNat m) a ∈ b := by
    constructor
    · intro h
      obtain ⟨-, i', -, m', -, x, -, a', ha, rfl, h1, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h2
      exact ⟨ha, h⟩
    · rintro ⟨ha, h⟩
      have hx : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ natPairs :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ha⟩, _, zfNat_mem_omega i, _,
        zfNat_mem_omega m, _, hx, a, ha, rfl, rfl, h⟩
  have hgf : ZFSet.IsFunc natPairs T.A g := by
    refine ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩
    obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, ha, h1, h2⟩ := hbf _ hm
    exact ⟨a, hgi.mpr ⟨ha, h1⟩, fun c hc ↦ h2 c (hgi.mp hc).1 (hgi.mp hc).2⟩
  have hgv (i m : ℕ) : apply g (ZFSet.pair (zfNat i) (zfNat m)) ∈ T.A ∧
      ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ b :=
    hgi.mp (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩))
  obtain ⟨l, hl⟩ := hg.avoid ρ hρ g hgm hgf fun i m ↦
    hbρ _ (zfNat_mem_omega m) _ (hgv i m).1 (hgv i m).2
  refine ⟨max k l, fun m hm' a ha haY ↦ hup _ _ (hY _ (zfNat_mem_omega m) (fun h ↦ ?_) a ha haY _
    (hgv l m).1 (hgv l m).2) (hl l le_rfl m (le_trans (le_max_right _ _) hm'))⟩
  have := zfNat_mem_iff.mp h
  omega

end Merge

/-! ### Generic conditions -/

section Generic

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T : TestSystem.{u}}
  {R O N H W r b ρ θ p q u : ZFSet.{u}}

/-- The values at the places `(i, m)` with `i ≤ m` which are possible below `s`. -/
private def Below (P le H s m a : ZFSet.{u}) : Prop := ∃ i ∈ ZFSet.omega, (i ∈ m ∨ i = m) ∧
  ∃ x ∈ natPairs, x = ZFSet.pair i m ∧ ∃ w ∈ P, ZFSet.pair w s ∈ le ∧ ZFSet.pair w (ZFSet.pair x a)
  ∈ H

/-- Densely many conditions have an upper bound for the values of a table. -/
private theorem exists_upper_below (hL : ReadsTables P T.A R d) (hA : T.A ∈ M.carrier)
    (hR : R ∈ M.carrier) (hO : O ∈ M.carrier) (hρR : ρ ∈ R) (hρ : IsBounded T R O ρ d)
    (hH : Table P natPairs T.A (wide T.A ρ) H) (hHM : H ∈ M.carrier) (hp : p ∈ P.P) :
    ∃ s, P.Le s p ∧ ∃ b ∈ M.carrier, b ⊆ ZFSet.prod ZFSet.omega T.A ∧
      Upper T.A R O (Below P.P P.le H s) b := by
  have hρM : ρ ∈ M.carrier := trans hR hρR
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hg : natPairs ∈ M.carrier := prod_mem hω hω
  have hPM := P.P_mem
  have hlM := P.le_mem
  have hW : wide T.A ρ ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hg hA)
  obtain ⟨s, hs, S, hS, hSc, hSW, hSv⟩ := hL.read hA hW hH hHM
    (fun _ _ ↦ ⟨ρ, hρR, fun _ _ ha ↦ (mem_wide.mp ha).2.2.2⟩) hp
  have hsM := trans hPM hs.mem_left
  let Y := ZFSet.pairSep (Below P.P P.le H s) ZFSet.omega T.A
  have hYM : Y ∈ M.carrier := pairSep_mem (by unfold Below; zfdef) hω hA
  have hY {m a} : ZFSet.pair m a ∈ Y ↔ m ∈ ZFSet.omega ∧ a ∈ T.A ∧ Below P.P P.le H s m a := by
    constructor
    · intro h
      obtain ⟨_, hm, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hm, ha, h⟩
    · exact fun ⟨hm, ha, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hm, _, ha, rfl, h⟩
  have hYS {m : ℕ} {a} (h : ZFSet.pair (zfNat m) a ∈ Y) : ∃ i < m + 1,
      ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a ∈ S := by
    obtain ⟨-, -, i, hi, him, x, -, rfl, w, -, hw, h⟩ := hY.mp h
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    refine ⟨i, ?_, hSv w _ _ hw h⟩
    rcases him with him | him
    · have := zfNat_mem_iff.mp him
      omega
    · have := zfNat_injective him
      omega
  obtain ⟨b, hb, hbs, h1, h2, k, hk, h3⟩ := exists_upper hA hR hO hρ hYM (fun m a h ↦ by
    obtain ⟨i, -, h'⟩ := hYS h
    exact ⟨(hY.mp h).2.1, (mem_wide.mp (hSW h')).2.2.2⟩) fun m ↦
      (Set.encard_le_encard fun a ha ↦ hYS ha).trans (encard_values_le (m + 1) fun i hi ↦
        hSc i m (by omega))
  exact ⟨s, hs, b, hb, hbs, h1, h2, k, hk, fun m hm hmk a ha h ↦ h3 m hm hmk a ha
    (hY.mpr ⟨hm, ha, h⟩)⟩

/-- **Generic conditions avoid the bad tests.** Below an `N`-generic condition, the names of double
sequences in `N` for a rate with finite sections avoid the bad tests. -/
theorem avoid_of_isNGenericIn (hL : ReadsTables P T.A R d) (hm : Model M.carrier θ N)
    (hPN : Has N P)
    (hA : T.A ∈ N) (hF : powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A) ∈ N) (hR : R ∈ N)
    (hO : O ∈ N) (hup : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad) (hg : GoodR T R N)
    (hq : IsNGenericIn M.carrier P N q) (hρR : ρ ∈ R) (hρ : IsBounded T R O ρ d) (hHN : H ∈ N)
    (hH : Table P natPairs T.A (wide T.A ρ) H) (hu : P.Le u q) :
    ∃ u', P.Le u' u ∧ ∃ k : ℕ, ∀ i ≥ k, ∀ m ≥ i, ∀ w, P.Le w u' → ∀ a,
      ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a) ∈ H → a ∉ T.bad := by
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hgr := grid_in hm hPN
  have hωA := Model.prod_mem hm hω hA
  obtain ⟨hPc, hPo⟩ := hPN
  let E := ZFSet.sep (fun s ↦ ∃ b ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A),
    Upper T.A R O (Below P.P P.le H s) b) P.P
  have hE : E ∈ N := sep_mem_model hm hPc (by unfold Upper Below; bdef hne)
  obtain ⟨d, hd, u', -, h1, h2⟩ := hq.2 E hE ZFSet.sep_subset (fun p hp ↦ by
    obtain ⟨s, hs, b, hb, hbs, h⟩ := exists_upper_below hL (hm.trans hA) (hm.trans hR)
      (hm.trans hO) hρR hρ hH (hm.trans hHN) hp
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs.mem_left, b, (mem_powersetIn (hm.trans hωA)).mpr ⟨hb, hbs⟩, h⟩,
      hs⟩) u hu
  obtain ⟨hd, hdN⟩ := ZFSet.mem_inter.mp hd
  obtain ⟨-, b, hb, h⟩ := ZFSet.mem_sep.mp hd
  obtain ⟨hbM, hbs⟩ := (mem_powersetIn (hm.trans hωA)).mp hb
  obtain ⟨b, hbN, h⟩ := exists_mem_model hm hωA (R := Upper T.A R O (Below P.P P.le H d))
    (by unfold Upper Below; bdef hne) hbM hbs h
  obtain ⟨k, hk⟩ := avoid_of_upper hm hω hA hg hup hbN h
  refine ⟨u', ‹_›, k, fun i hi m hmi w hw a ha ↦ hk m (le_trans hi hmi) a (hH.mem ha).2.2
    ⟨_, zfNat_mem_omega i, ?_, _, (hH.mem ha).2.1, rfl, w, hw.mem_left, hw.trans ‹_›, ha⟩⟩
  rcases Nat.lt_or_ge i m with h | h
  · exact .inl (zfNat_mem_iff.mpr h)
  · exact .inr (by rw [Nat.le_antisymm hmi h])

/-- **Thinning.** Let the conditions `r i` belong to a sequence in `N`. There is a sequence of
extensions in `N` such that for almost all `i` the `i`-th one forces the values in the first `c`
rows of the table not to be bad from `i` on. -/
theorem exists_thinning (hL : ReadsTables P T.A R d) (hm : Model M.carrier θ N) (hPN : Has N P)
    (hA : T.A ∈ N) (hF : powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A) ∈ N)
    (hR : R ∈ N) (hO : O ∈ N)
    (hup : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad) (hg : GoodR T R N)
    (hH : Table P natPairs T.A W H) (hHN : H ∈ N) (hWM : W ∈ M.carrier) {c : ℕ}
    (hWR : Rated R W)
    (hW : ∀ e < c, ∃ ρ ∈ R, IsBounded T R O ρ d ∧ ∀ m a,
      ZFSet.pair (ZFSet.pair (zfNat e) m) a ∈ W → ZFSet.pair m a ∈ ρ)
    (hrN : r ∈ N) (hr : ZFSet.IsFunc ZFSet.omega P.P r) :
    ∃ s ∈ N, ZFSet.IsFunc ZFSet.omega P.P s ∧
      (∀ i : ℕ, P.Le (apply s (zfNat i)) (apply r (zfNat i))) ∧
      ∃ k : ℕ, ∀ i ≥ k, ∀ e < c, ∀ m ≥ i, ∀ w, P.Le w (apply s (zfNat i)) → ∀ a,
        ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ H → a ∉ T.bad := by
  classical
  have hω := omega_in hm hPN
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hgr := grid_in hm hPN
  have hωA := Model.prod_mem hm hω hA
  have hωP := Model.prod_mem hm hω hPN.carrier
  obtain ⟨hPc, hPo⟩ := hPN
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hgM := hm.trans hgr
  have hAM := hm.trans hA
  have hHM := hm.trans hHN
  have hrM := hm.trans hrN
  have hPM := P.P_mem
  have hlM := P.le_mem
  have hrf := isFunction_of_isFunc hr
  have hrp (i : ℕ) : ZFSet.pair (zfNat i) (apply r (zfNat i)) ∈ r :=
    pair_apply_mem hrf ((dom_eq_of_isFunc hr).symm ▸ zfNat_mem_omega i)
  have hcω := zfNat_mem_omega.{u} c
  have hcN : zfNat c ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne hcω
  obtain ⟨σ, hσ⟩ := hL.width
  have hsl := definable_slim hσ hAM
  have hSl := powersetIn_mem (prod_mem hωM hAM)
  -- the conditions which leave few values
  let Few (s : ZFSet.{u}) : Prop := ∀ e ∈ ZFSet.omega,
    ∃ S ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A), Slim M.carrier T.A d S ∧
      ∀ m ∈ ZFSet.omega, (e ∈ m ∨ e = m) → ∀ w ∈ P.P, ZFSet.pair w s ∈ P.le → ∀ a ∈ T.A,
        ZFSet.pair w (ZFSet.pair (ZFSet.pair e m) a) ∈ H → ZFSet.pair m a ∈ S
  have hFew {p} (hp : p ∈ P.P) : ∃ s, P.Le s p ∧ Few s := by
    obtain ⟨s, hs, S, hS, hSc, hSW, hSv⟩ := hL.read hAM hWM hH hHM hWR hp
    refine ⟨s, hs, fun e he ↦ ?_⟩
    have heM := trans hωM he
    let S' := ZFSet.pairSep (fun m a ↦ (e ∈ m ∨ e = m) ∧ ZFSet.pair (ZFSet.pair e m) a ∈ S)
      ZFSet.omega T.A
    have hSM : S' ∈ M.carrier := pairSep_mem (by zfdef) hωM hAM
    have hSs : S' ⊆ ZFSet.prod ZFSet.omega T.A := fun z hz ↦ by
      obtain ⟨m, hm, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hm, ha⟩
    refine ⟨S', (mem_powersetIn (prod_mem hωM hAM)).mpr ⟨hSM, hSs⟩, ⟨hSM, hSs, fun m ↦ ?_⟩,
      fun m hm hem w _ hw a ha h ↦ ZFSet.mem_pairSep.mpr ⟨m, hm, a, ha, rfl, hem, hSv w _ _ hw h⟩⟩
    have hS' {a} (h : a ∈ slice S' m) : (e ∈ zfNat m ∨ e = zfNat m) ∧
        ZFSet.pair (ZFSet.pair e (zfNat m)) a ∈ S := by
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    by_cases hem : e ≤ m
    · exact (Set.encard_le_encard fun a ha ↦ (hS' ha).2).trans (hSc e m hem)
    · refine (Set.encard_eq_zero.mpr (Set.eq_empty_of_forall_notMem fun a ha ↦ hem ?_)).le.trans
        zero_le
      rcases (hS' ha).1 with h | h
      · exact (zfNat_mem_iff.mp h).le
      · exact (zfNat_injective h).le
  -- the values possible in a row
  let Row (s e m a : ZFSet.{u}) : Prop := (e ∈ m ∨ e = m) ∧ ∃ i ∈ ZFSet.omega, (i ∈ m ∨ i = m) ∧
    ∃ t ∈ P.P, ZFSet.pair i t ∈ s ∧ ∃ x ∈ natPairs, x = ZFSet.pair e m ∧ ∃ w ∈ P.P,
      ZFSet.pair w t ∈ P.le ∧ ZFSet.pair w (ZFSet.pair x a) ∈ H
  -- the choice in the model
  have hchoice : ∃ s ∈ M.carrier, ZFSet.IsFunc ZFSet.omega P.P s ∧
      (∀ i : ℕ, P.Le (apply s (zfNat i)) (apply r (zfNat i))) ∧ ∀ e ∈ zfNat c,
        ∃ b ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A), Upper T.A R O (Row s e) b := by
    obtain ⟨s, hs, hsf, hsp⟩ := exists_selector_of_definable (M := M.carrier) (I := ZFSet.omega)
      (B := P.P) (P := fun i s ↦ (∀ t ∈ P.P, ZFSet.pair i t ∈ r → ZFSet.pair s t ∈ P.le) ∧ Few s)
      hωM hPM (by unfold Few; zfdef [hsl]) fun i hi ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨s, hs, h⟩ := hFew (apply_mem_codomain hr hi)
        refine ⟨s, hs.mem_left, fun t _ ht ↦ ?_, h⟩
        rw [← apply_eq_of_mem hrf ht]
        exact hs
    refine ⟨s, hs, hsf, fun i ↦ (hsp _ (zfNat_mem_omega i)).1 _ (apply_mem_codomain hr
      (zfNat_mem_omega i)) (hrp i), fun e he ↦ ?_⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hcω he)
    have he' := zfNat_mem_iff.mp he
    obtain ⟨ρ, -, hρ, hρW⟩ := hW e he'
    have heM := trans hωM (zfNat_mem_omega.{u} e)
    let Y := ZFSet.pairSep (Row s (zfNat e)) ZFSet.omega T.A
    have hYM : Y ∈ M.carrier := pairSep_mem (by unfold Row; zfdef) hωM hAM
    have hY {m a} : ZFSet.pair m a ∈ Y ↔ m ∈ ZFSet.omega ∧ a ∈ T.A ∧ Row s (zfNat e) m a := by
      constructor
      · intro h
        obtain ⟨_, hm, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hm, ha, h⟩
      · exact fun ⟨hm, ha, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hm, _, ha, rfl, h⟩
    choose S hS using fun i : ℕ ↦ (hsp _ (zfNat_mem_omega i)).2 _ (zfNat_mem_omega e)
    have hYS {m : ℕ} {a} (h : ZFSet.pair (zfNat m) a ∈ Y) : ∃ i < m + 1, a ∈ slice (S i) m := by
      obtain ⟨-, ha, hem, i, hi, him, t, -, hit, x, -, rfl, w, hwP, hw, h⟩ := hY.mp h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      rw [← apply_eq_of_mem (isFunction_of_isFunc hsf) hit] at hw
      refine ⟨i, ?_, (hS i).2.2 _ (zfNat_mem_omega m) hem w hwP hw a ha h⟩
      rcases him with him | him
      · have := zfNat_mem_iff.mp him
        omega
      · have := zfNat_injective him
        omega
    obtain ⟨b, hb, hbs, h1, h2, k, hk, h3⟩ := exists_upper hAM (hm.trans hR) (hm.trans hO) hρ hYM
      (fun m a h ↦ by
        obtain ⟨-, ha, -, _, -, -, _, -, -, _, -, rfl, w, -, -, h⟩ := hY.mp h
        exact ⟨ha, hρW _ _ (hH.small h)⟩) fun m ↦ (Set.encard_le_encard fun a ha ↦ hYS ha).trans
          (encard_values_le (m + 1) fun i _ ↦ (hS i).2.1.bound m)
    exact ⟨b, (mem_powersetIn (prod_mem hωM hAM)).mpr ⟨hb, hbs⟩, h1, h2, k, hk,
      fun m hm hmk a ha h ↦ h3 m hm hmk a ha (hY.mpr ⟨hm, ha, h⟩)⟩
  -- the choice in the submodel
  obtain ⟨s, hs, hsf, hsr, hsu⟩ := hchoice
  let Fun (s : ZFSet.{u}) : Prop := (∀ z ∈ s, z ∈ ZFSet.prod ZFSet.omega P.P) ∧
    ∀ i ∈ ZFSet.omega, ∃ t ∈ P.P, ZFSet.pair i t ∈ s ∧ (∀ t' ∈ P.P, ZFSet.pair i t' ∈ s → t' = t) ∧
      ∀ t' ∈ P.P, ZFSet.pair i t' ∈ r → ZFSet.pair t t' ∈ P.le
  obtain ⟨s, hsN, ⟨hs1, hs2⟩, hsu⟩ := exists_mem_model hm hωP (R := fun s ↦ Fun s ∧
    ∀ e ∈ zfNat c, ∃ b ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A),
      Upper T.A R O (Row s e) b) (by unfold Fun Upper Row; bdef hne) hs hsf.1
    ⟨⟨fun z hz ↦ hsf.1 hz, fun i hi ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      have hsF := isFunction_of_isFunc hsf
      refine ⟨_, apply_mem_codomain hsf hi, pair_apply_mem hsF ((dom_eq_of_isFunc hsf).symm ▸ hi),
        fun t _ ht ↦ (apply_eq_of_mem hsF ht).symm, fun t _ ht ↦ ?_⟩
      rw [← apply_eq_of_mem hrf ht]
      exact hsr i⟩, hsu⟩
  have hsf : ZFSet.IsFunc ZFSet.omega P.P s := ⟨fun z hz ↦ hs1 z hz, fun i hi ↦ by
    obtain ⟨t, -, h1, h2, -⟩ := hs2 i hi
    exact ⟨t, h1, fun t' h ↦ h2 t' (ZFSet.pair_mem_prod.mp (hs1 _ h)).2 h⟩⟩
  have hsF := isFunction_of_isFunc hsf
  have hsp (i : ℕ) : ZFSet.pair (zfNat i) (apply s (zfNat i)) ∈ s :=
    pair_apply_mem hsF ((dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_omega i)
  have hfree : ∀ e < c, ∃ k : ℕ, ∀ m ≥ k, ∀ a ∈ T.A, Row s (zfNat e) (zfNat m) a → a ∉ T.bad := by
    intro e he
    have heN : zfNat e ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 hne
      (zfNat_mem_omega e)
    obtain ⟨b, hb, h⟩ := hsu _ (zfNat_mem_iff.mpr he)
    obtain ⟨hbM, hbs⟩ := (mem_powersetIn (hm.trans hωA)).mp hb
    obtain ⟨b, hbN, h⟩ := exists_mem_model hm hωA (R := Upper T.A R O (Row s (zfNat e)))
      (by unfold Upper Row; bdef hne) hbM hbs h
    exact avoid_of_upper hm hω hA hg hup hbN h
  choose! k hk using hfree
  refine ⟨s, hsN, hsf, fun i ↦ ?_, c + (Finset.range c).sup k, fun i hi e he m hmi w hw a ha ↦
    hk e he m ?_ a (hH.mem ha).2.2 ⟨.inl (zfNat_mem_iff.mpr (by omega)), _, zfNat_mem_omega i, ?_,
      _, hw.mem_right, hsp i, _, (hH.mem ha).2.1, rfl, w, hw.mem_left, hw, ha⟩⟩
  · obtain ⟨t, -, h1, -, h2⟩ := hs2 _ (zfNat_mem_omega i)
    rw [apply_eq_of_mem hsF h1]
    exact h2 _ (apply_mem_codomain hr (zfNat_mem_omega i)) (hrp i)
  · have := Finset.le_sup (f := k) (Finset.mem_range.mpr he)
    omega
  · rcases Nat.lt_or_ge i m with h | h
    · exact .inl (zfNat_mem_iff.mpr h)
    · exact .inr (by rw [Nat.le_antisymm hmi h])

/-- **The one-step property.** Let all rates have finite sections and let there be no tests to be
caught. Then proper posets which read these tables have the one-step property for each parameter
such that the submodels with this parameter contain `O` and the set of sequences of tests. -/
theorem ReadsTables.oneStepR {z : ZFSet.{u}} (hL : ReadsTables P T.A R d)
    (hprop : IsProperIn M.carrier P)
    (hT : T.IsIn M.carrier) (hU : T.U = ∅)
    (hup : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad)
    (hb : ∀ ρ ∈ R, IsBounded T R O ρ d) (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → T.A ∈ N →
      O ∈ N ∧ powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A) ∈ N) : OneStepR M T R P z := by
  intro θ N W D r g c n hθ hreg h1 hpow hN hPc hPo hz' hTN hRN hg hDN hWN hD hWR hrN hgN hi hf
  have hm : Model M.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  have hPN : Has N P := ⟨hPc, hPo⟩
  obtain ⟨hON, hF⟩ := hz θ N hm hz' hTN.A
  have hne : ∃ a, a ∈ N := ⟨_, hPc⟩
  obtain ⟨s, hsN, hsf, hsr, k, hk⟩ := exists_thinning (c := c) hL hm hPN hTN.A hF hRN hON hup hg
    hD hDN (hm.trans hWN) hWR (fun e _ ↦ by
      obtain ⟨ρ, hρ, h⟩ := hWR _ (zfNat_mem_omega e)
      exact ⟨ρ, hρ, hb ρ hρ, h⟩) hrN hi.func
  have hkω := zfNat_mem_omega.{u} k
  have hkN : zfNat k ∈ N := elemSubmodel_omega_subset hθ hreg hm.omega hN.2.2 hne hkω
  have hskN : apply s (zfNat k) ∈ N := by
    obtain ⟨t, htN, ht⟩ := hm.pick (hm.section_mem hPc hsN hkN) ⟨apply s (zfNat k),
      ZFSet.mem_sep.mpr ⟨apply_mem_codomain hsf hkω, pair_apply_mem (isFunction_of_isFunc hsf)
        ((dom_eq_of_isFunc hsf).symm ▸ hkω)⟩⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hsf) (ZFSet.mem_sep.mp ht).2]
  obtain ⟨q, -, hqs, hq⟩ := hprop θ hθ hreg h1 hpow N hN hPc hPo _ (apply_mem_codomain hsf hkω) hskN
  refine ⟨q, hqs.trans ((hsr k).trans (hi.below k)), hq, fun G hG hqG ↦
    ⟨goodR_of_goodAt hm hpow hPN hTN hT hRN hg.trace hq ⟨fun ρ hρ H hHN hH u hu ↦
      avoid_of_isNGenericIn hL hm hPN hTN.A hF hRN hON hup hg hq hρ (hb ρ hρ) hHN hH hu,
      fun t _ ht u hu j ↦ ?_⟩ hG hqG, fun e he m hmn p hpG a ha ↦ ?_⟩⟩
  · obtain ⟨_, _, -, h⟩ := ht.dense u hu.mem_left _ (zfNat_mem_omega j)
    exact (ZFSet.notMem_empty _ (hU ▸ ht.small h)).elim
  · obtain ⟨t, -, htp, htq⟩ := hG.directed hpG hqG
    rcases Nat.lt_or_ge m k with hmk | hmk
    · rw [hD.unique (hD.down htp ha) (hD.down (htq.trans (hqs.trans (hsr k)))
        (hi.decides k e he m hmk))]
      exact hf e he m hmn
    · exact hk k le_rfl e he m hmk t (htq.trans hqs) a (hD.down htp ha)

/-- The Laver property supplies the standard widths for every system with finite sections. -/
theorem ReadsTables.of_laver (hL : HasLaverProperty P)
    (hb : ∀ ρ ∈ R, IsBounded T R O ρ) : ReadsTables P T.A R Nat.succ := by
  refine ⟨exists_width_of_primrec .succ, fun hA hW hD hDM hWR ↦
    exists_slalom hL hA hW hD hDM fun e m ↦ ?_⟩
  obtain ⟨ρ, hρ, h⟩ := hWR _ (zfNat_mem_omega e)
  exact ((hb ρ hρ).finite m).subset fun a ha ↦ h _ _ ha

/-- **The one-step property at the standard widths.** -/
theorem oneStepR_of_mem {z : ZFSet.{u}} (hL : HasLaverProperty P) (hprop : IsProperIn M.carrier P)
    (hT : T.IsIn M.carrier) (hU : T.U = ∅)
    (hup : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad)
    (hb : ∀ ρ ∈ R, IsBounded T R O ρ) (hz : ∀ θ N, Model M.carrier θ N → z ∈ N → T.A ∈ N →
      O ∈ N ∧ powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A) ∈ N) : OneStepR M T R P z :=
  (ReadsTables.of_laver hL hb).oneStepR hprop hT hU hup hb hz

/-- **The one-step property for some parameter.** -/
theorem exists_oneStepR (hL : HasLaverProperty P) (hprop : IsProperIn M.carrier P)
    (hT : T.IsIn M.carrier) (hU : T.U = ∅) (hO : O ∈ M.carrier)
    (hup : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad)
    (hb : ∀ ρ ∈ R, IsBounded T R O ρ) : ∃ z ∈ M.carrier, OneStepR M T R P z := by
  obtain ⟨z, hz, hzN⟩ := exists_parameter (V := M.carrier) (xs := [O,
    powersetIn M.carrier (ZFSet.prod ZFSet.omega T.A)]) (by
      simp [hO, powersetIn_mem (prod_mem (omega_mem (M := M.carrier)) hT.A)])
  refine ⟨z, hz, oneStepR_of_mem hL hprop hT hU hup hb fun θ N hm hz' _ ↦ ?_⟩
  have hzN := hzN θ N hm hz'
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hzN
  exact hzN

end Generic

end TopologyByExample.Forcing.MeasuredModel
