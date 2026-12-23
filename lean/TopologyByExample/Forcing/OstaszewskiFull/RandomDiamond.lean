/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
public import TopologyByExample.Forcing.RandomExtension.Model
import all TopologyByExample.Forcing.ConvergenceModels.SplittingDiamondInternal
import all TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import all TopologyByExample.Forcing.Examples.PFAModelOCA
import all TopologyByExample.Forcing.OstaszewskiModels.Runs
import all TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.OstaszewskiFull.RandomDigits
import TopologyByExample.Forcing.Examples.NSVGammaNModel
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The splitting diamond after adding random reals

Let `κ > ℵ₁` be a cardinal of a transitive model `V`. The splitting diamond holds after adding `κ`
random reals to `V`, without any assumption on `V`.

A family of finite sets, as in the principle, has a name which uses at most `ℵ₁` coordinates. So we
can choose random reals `r δ k`, for `δ < ω₁` and `k < ω`, whose digits lie at other coordinates.
The colour of `n` at `δ` is the least `k` for which `r δ k` takes the value `1` at `n`. Let `A` be a
set of countable ordinals. For all `δ` in a closed unbounded set, the name of `A ∩ δ` uses none
of the coordinates of the reals `r δ k`. For such `δ` let `X` be the set of the numbers chosen by
`A` at `δ`. The set `D k` of the members of `X` whose colour is not less than `k` belongs to a
submodel over which `r δ k` is random. If `X` is infinite, then by induction all sets `D k` are
infinite, and infinitely many members of `D k` have the colour `k`.

The theorem is due to Moore, Hrušák and Džamonja.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomDiamond

open TransitiveModel SplittingCompacta Runs

section Coordinates

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ π : ZFSet.{u}}

/-- If each member of `J` is related to at most one member of `D`, then the set of the members of
`D` related to a member of `J` is not larger than `J`. -/
private theorem hasInjectionIn_related {D J μ : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hJ : J ∈ M) (hμ : μ ∈ M) (hR : Definable2 M R)
    (hu : ∀ x ∈ J, ∀ d ∈ D, ∀ d' ∈ D, R d x → R d' x → d = d') (hJμ : HasInjectionIn M J μ)
    {E : ZFSet.{u}} (hE : E ∈ M) (hED : E ⊆ D) (hER : ∀ d ∈ E, ∃ x ∈ J, R d x) :
    HasInjectionIn M E μ := by
  obtain ⟨s, hs, hsf, h⟩ := exists_selector_of_definable hE hJ hR hER
  refine hasInjectionIn_trans hE hJ hμ ⟨s, hs, hsf, fun a ha b hb y hy h₁ h₂ ↦ ?_⟩ hJμ
  have h₃ := h a ha
  have h₄ := h b hb
  rw [apply_eq_of_mem (isFunction_of_isFunc hsf) h₁] at h₃
  rw [apply_eq_of_mem (isFunction_of_isFunc hsf) h₂] at h₄
  exact hu y hy a (hED ha) b (hED hb) h₃ h₄

/-- There are `ℵ₁` indices whose digits avoid a given set of size `ℵ₁`. -/
private theorem exists_indices (hκ : κ ∈ M) (hcard : IsCardinalIn M κ) (h1 : aleph1In M ∈ κ)
    (hπ : π ∈ M) (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) {J : ZFSet.{u}} (hJ : J ∈ M)
    (hJ1 : HasInjectionIn M J (aleph1In M)) :
    ∃ ι ∈ M, IsInjection (ZFSet.prod (aleph1In M) ZFSet.omega) κ ι ∧
      ∀ z i n x, ZFSet.pair z i ∈ ι → ZFSet.pair (ZFSet.pair i n) x ∈ π → x ∉ J := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hO : aleph1In M ∈ M := aleph1In_mem
  have hOκ : aleph1In M ⊆ κ := hcard.1.isTransitive _ h1
  have hωκ : ZFSet.omega ⊆ κ := fun _ h ↦ hOκ (omega_subset_aleph1In h)
  have hZ := prod_mem hO hω
  obtain ⟨ρ, hρ, hρi⟩ := hasInjectionIn_prod_of_bounds hκ hcard hωκ hκ hZ (hasInjectionIn_refl hκ)
    (hasInjectionIn_prod_of_bounds hκ hcard hωκ hO hω (hasInjectionIn_of_subset hO hOκ)
      (hasInjectionIn_of_subset hω hωκ))
  obtain ⟨α, hα, hαJ⟩ : ∃ α ∈ κ, ∀ z ∈ ZFSet.prod (aleph1In M) ZFSet.omega, ∀ i ∈ κ,
      ZFSet.pair (ZFSet.pair α z) i ∈ ρ → ∀ n ∈ ZFSet.omega, ∀ x ∈ J,
        ZFSet.pair (ZFSet.pair i n) x ∉ π := by
    by_contra! hcon
    refine hcard.2 _ h1 (hasInjectionIn_related (R := fun α x ↦
      ∃ z ∈ ZFSet.prod (aleph1In M) ZFSet.omega, ∃ i ∈ κ, ZFSet.pair (ZFSet.pair α z) i ∈ ρ ∧
        ∃ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i n) x ∈ π) hJ hO (by zfdef) ?_ hJ1 hκ
      (fun _ h ↦ h) fun α hα ↦ ?_)
    · rintro x hx α hα α' hα' ⟨z, hz, i, hi, hzi, n, hn, h⟩ ⟨z', hz', i', hi', hzi', n', hn', h'⟩
      have hxκ := (ZFSet.pair_mem_prod.mp (hπi.1.1 h)).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hπi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hi', hn'⟩) x hxκ h h')
      exact (ZFSet.pair_inj.mp (hρi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα, hz⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hα', hz'⟩) i hi hzi hzi')).1
    · obtain ⟨z, hz, i, hi, hzi, n, hn, x, hx, h⟩ := hcon α hα
      exact ⟨x, hx, z, hz, i, hi, hzi, n, hn, h⟩
  have hαM := trans hκ hα
  have hZκ := prod_mem hZ hκ
  let ι := ZFSet.sep (fun w ↦ ∃ z ∈ ZFSet.prod (aleph1In M) ZFSet.omega, ∃ i ∈ κ,
    w = ZFSet.pair z i ∧ ZFSet.pair (ZFSet.pair α z) i ∈ ρ)
      (ZFSet.prod (ZFSet.prod (aleph1In M) ZFSet.omega) κ)
  have hm {z i : ZFSet.{u}} : ZFSet.pair z i ∈ ι ↔ z ∈ ZFSet.prod (aleph1In M) ZFSet.omega ∧
      i ∈ κ ∧ ZFSet.pair (ZFSet.pair α z) i ∈ ρ := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, z', hz, i', hi, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hz, hi, h⟩
    · exact fun ⟨hz, hi, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hi⟩, z, hz, i, hi, rfl, h⟩
  refine ⟨ι, sep_mem_of_definable (by zfdef) hZκ, ⟨⟨ZFSet.sep_subset, fun z hz ↦ ?_⟩,
    fun a ha b hb y hy h₁ h₂ ↦ ?_⟩, fun z i n x hz h hx ↦ ?_⟩
  · obtain ⟨i, hi, hu⟩ := hρi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα, hz⟩)
    exact ⟨i, hm.mpr ⟨hz, (ZFSet.pair_mem_prod.mp (hρi.1.1 hi)).2, hi⟩,
      fun j hj ↦ hu j (hm.mp hj).2.2⟩
  · exact (ZFSet.pair_inj.mp (hρi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα, ha⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hα, hb⟩) y hy (hm.mp h₁).2.2 (hm.mp h₂).2.2)).2
  · obtain ⟨hz, hi, hzi⟩ := hm.mp hz
    exact hαJ z hz i hi hzi n (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hπi.1.1 h)).1).2 x hx
      h

/-- For almost all `δ`, the digits of the reals with indices belonging to `δ` avoid the countable
sets assigned to the ordinals below `δ`. -/
private theorem exists_club_avoiding (hκ : κ ∈ M) (hπ : π ∈ M)
    (hπi : IsInjection (ZFSet.prod κ ZFSet.omega) κ π) {ι R : ZFSet.{u}} (hι : ι ∈ M)
    (hιi : IsInjection (ZFSet.prod (aleph1In M) ZFSet.omega) κ ι) (hR : R ∈ M)
    (hRc : ∀ ξ ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun x ↦ ZFSet.pair ξ x ∈ R) κ)) :
    ∃ E ∈ M, IsClubIn M E ∧ ∀ δ ∈ E, ∀ ξ ∈ δ, ∀ k i n x, ZFSet.pair (ZFSet.pair δ k) i ∈ ι →
      ZFSet.pair (ZFSet.pair i n) x ∈ π → ZFSet.pair ξ x ∉ R := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hO : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨E, hE, hEc, h⟩ := IndependentSplitting.exists_club_closed (M := M) (R := fun ξ β ↦
    ∀ δ ∈ aleph1In M, (∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, ∃ x ∈ κ,
      ZFSet.pair (ZFSet.pair δ k) i ∈ ι ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π ∧
        ZFSet.pair ξ x ∈ R) → δ ∈ β) (by zfdef) fun ξ hξ ↦ by
    have hξM := trans hO hξ
    have hJ : ZFSet.sep (fun x ↦ ZFSet.pair ξ x ∈ R) κ ∈ M := sep_mem_of_definable (by zfdef) hκ
    have hS : ZFSet.sep (fun δ ↦ ∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega, ∃ x ∈ κ,
      ZFSet.pair (ZFSet.pair δ k) i ∈ ι ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π ∧
        ZFSet.pair ξ x ∈ R) (aleph1In M) ∈ M := sep_mem_of_definable (by zfdef) hO
    obtain ⟨β, hβ, hb⟩ := oca_countable_subset_aleph1_bounded hS ZFSet.sep_subset
      (hasInjectionIn_related (R := fun δ x ↦ ∃ k ∈ ZFSet.omega, ∃ i ∈ κ, ∃ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair δ k) i ∈ ι ∧ ZFSet.pair (ZFSet.pair i n) x ∈ π) hJ hω (by zfdef)
        (by
          rintro x hx δ hδ δ' hδ' ⟨k, hk, i, hi, n, hn, hki, h⟩
            ⟨k', hk', i', hi', n', hn', hki', h'⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hπi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩) _
            (ZFSet.pair_mem_prod.mpr ⟨hi', hn'⟩) x (ZFSet.sep_subset hx) h h')
          exact (ZFSet.pair_inj.mp (hιi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδ, hk⟩) _
            (ZFSet.pair_mem_prod.mpr ⟨hδ', hk'⟩) i hi hki hki')).1) (hRc ξ hξ) hS
        ZFSet.sep_subset fun δ hδ ↦ by
          obtain ⟨-, k, hk, i, hi, n, hn, x, hx, h₁, h₂, h₃⟩ := ZFSet.mem_sep.mp hδ
          exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, h₃⟩, k, hk, i, hi, n, hn, h₁, h₂⟩)
    exact ⟨β, hβ, fun δ hδ h ↦ hb δ (ZFSet.mem_sep.mpr ⟨hδ, h⟩)⟩
  refine ⟨E, hE, hEc, fun δ hδ ξ hξ k i n x hk hi hx ↦ ?_⟩
  have hδ1 := hEc.1 hδ
  obtain ⟨β, hβ, -, β', hβ', hb⟩ := (h δ hδ).2 ξ hξ
  obtain ⟨hz, hiκ⟩ := ZFSet.pair_mem_prod.mp (hιi.1.1 hk)
  obtain ⟨hz', hxκ⟩ := ZFSet.pair_mem_prod.mp (hπi.1.1 hi)
  have hd := hb δ hδ1 ⟨k, (ZFSet.pair_mem_prod.mp hz).2, i, hiκ, n, (ZFSet.pair_mem_prod.mp hz').2,
    x, hxκ, hk, hi, hx⟩
  have ho := isOrdinal_aleph1In.mem hδ1
  exact ZFSet.mem_irrefl _ (ho.isTransitive.mem_trans hd (ho.isTransitive.mem_trans hβ' hβ))

end Coordinates

/-! ### The colouring -/

/-- The real with index `(δ, k)` takes the value `1` at `n`. -/
def Hit (κ π ι B δ k n : ZFSet.{u}) : Prop :=
  ∃ i ∈ κ, ZFSet.pair (ZFSet.pair δ k) i ∈ ι ∧ ∃ x ∈ B, ZFSet.pair (ZFSet.pair i n) x ∈ π

/-- A nonempty definable set of natural numbers has a least member. -/
private theorem exists_least {p : ZFSet.{u} → Prop} (h : ∃ k ∈ ZFSet.omega, p k) :
    ∃ k ∈ ZFSet.omega, p k ∧ ∀ j ∈ k, ¬ p j := by
  classical
  have h' : ∃ k : ℕ, p (zfNat k) := by
    obtain ⟨k, hk, hp⟩ := h
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, hp⟩
  refine ⟨_, zfNat_mem_omega (Nat.find h'), Nat.find_spec h', fun j hj hp ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (Nat.find h')) hj)
  exact Nat.find_min h' (zfNat_mem_iff.mp hj) hp

/-- **The splitting diamond after adding random reals.** If `κ > ℵ₁` is a cardinal of a transitive
model, then the splitting diamond holds in the extension by `κ` random reals. -/
theorem _root_.TopologyByExample.Forcing.randomPoset_splittingDiamondIn (M : CTM.{u})
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ) (hcard : IsCardinalIn M.carrier κ)
    (h1 : aleph1In M.carrier ∈ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hωκ) G) :
    SplittingDiamondIn (M.extend _ hG).carrier := by
  have hccc : HasCCC M.carrier (randomPoset M.carrier κ hκ hωκ) := randomPoset_hasCCC hκ hωκ
  have e1 := ccc_aleph1In_eq M _ hccc hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO1 : IsCardinalIn M.carrier (aleph1In M.carrier) := isCardinalIn_aleph1In
  have hΦ := b3FinSubsetsIn_mem hO
  have eΦ : b3FinSubsetsIn (M.extend _ hG).carrier (aleph1In M.carrier) =
      b3FinSubsetsIn M.carrier (aleph1In M.carrier) := ZFSet.ext fun a ↦
    (mem_finSubsetsIn_iff (hsub hO)).trans (mem_finSubsetsIn_iff hO).symm
  have h2κ : aleph2In M.carrier ⊆ κ := fun ξ hξ ↦ by
    rcases (isOrdinal_aleph2In (M := M.carrier)).mem_trichotomous hcard.1 with h | h | h
    · exact hcard.1.isTransitive _ h hξ
    · exact h ▸ hξ
    · exact (hcard.2 _ h1 (hasInjectionIn_of_mem_cardSuccIn hO h)).elim
  obtain ⟨π, hπ, hπi, hπω⟩ := exists_digits hκ hcard h2κ
  have hB := ones_mem M hκ hωκ hG
  set B := ones M hκ hωκ G with hBdef
  intro C hC
  rw [e1, eΦ]
  set Φ := b3FinSubsetsIn M.carrier (aleph1In M.carrier) with hΦdef
  -- The coordinates used by a name of `C`.
  let O := ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega Φ)
  have hOM : O ∈ M.carrier := prod_mem hO (prod_mem hω hΦ)
  have hO1' : HasInjectionIn M.carrier O (aleph1In M.carrier) :=
    hasInjectionIn_prod_of_bounds hO hO1 omega_subset_aleph1In hO (prod_mem hω hΦ)
      (hasInjectionIn_refl hO) (hasInjectionIn_prod_of_bounds hO hO1 omega_subset_aleph1In hω hΦ
        (hasInjectionIn_of_subset hω omega_subset_aleph1In)
        (b3_hasInjectionIn_finSubsetsIn hO hO hO1 omega_subset_aleph1In (hasInjectionIn_refl hO)))
  obtain ⟨S, hS, -, hS1, hSW⟩ := exists_supports M hκ hωκ hG hOM (inter_mem hC (hsub hOM))
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨ι, hι, hιi, hιS⟩ := exists_indices hκ hcard h1 hπ hπi
    (sep_mem_of_definable (by zfdef) hκ) (hS1 _ hO isOrdinal_aleph1In omega_subset_aleph1In hO1')
  -- The colouring.
  have hκV := hsub hκ
  have hπV := hsub hπ
  have hιV := hsub hι
  have hωV := hsub hω
  have hOV := hsub hO
  have hCol := prod_mem hOV (prod_mem hωV hωV)
  let c := ZFSet.sep (fun w ↦ ∃ δ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega,
    w = ZFSet.pair δ (ZFSet.pair n l) ∧ ((Hit κ π ι B δ l n ∧ ∀ j ∈ l, ¬ Hit κ π ι B δ j n) ∨
      ((∀ j ∈ l, j ≠ j) ∧ ∀ j ∈ ZFSet.omega, ¬ Hit κ π ι B δ j n)))
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hcV : c ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by unfold Hit; zfdef) hCol
  have hcm {δ n l : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) (hn : n ∈ ZFSet.omega)
      (hl : l ∈ ZFSet.omega) : Tr c δ n l ↔
        ((Hit κ π ι B δ l n ∧ ∀ j ∈ l, ¬ Hit κ π ι B δ j n) ∨
          ((∀ j ∈ l, j ≠ j) ∧ ∀ j ∈ ZFSet.omega, ¬ Hit κ π ι B δ j n)) := by
    rw [Tr, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, δ', -, n', -, l', -, he, h⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact h
    · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, ZFSet.pair_mem_prod.mpr ⟨hn, hl⟩⟩, δ, hδ, n, hn,
        l, hl, rfl, h⟩
  refine ⟨c, hcV, fun δ hδ n hn ↦ ?_, fun A hA hA1 E hE hEc ↦ ?_⟩
  · by_cases h : ∃ k ∈ ZFSet.omega, Hit κ π ι B δ k n
    · obtain ⟨l, hl, hh, hlt⟩ := exists_least h
      refine ⟨l, hl, (hcm hδ hn hl).mpr (.inl ⟨hh, hlt⟩), fun l' hl' h' ↦ ?_⟩
      rcases (hcm hδ hn hl').mp h' with ⟨hh', hlt'⟩ | ⟨-, hno⟩
      · rcases (isOrdinal_omega.mem hl').mem_trichotomous (isOrdinal_omega.mem hl) with h | h | h
        · exact (hlt _ h hh').elim
        · exact h
        · exact (hlt' _ h hh).elim
      · exact (hno l hl hh).elim
    · push Not at h
      refine ⟨∅, ZFSet.omega_zero, (hcm hδ hn ZFSet.omega_zero).mpr
        (.inr ⟨fun j hj ↦ (ZFSet.notMem_empty _ hj).elim, h⟩), fun l' hl' h' ↦ ?_⟩
      rcases (hcm hδ hn hl').mp h' with ⟨hh', -⟩ | ⟨he, -⟩
      · exact (h _ hl' hh').elim
      · exact (ZFSet.eq_empty _).mpr fun j hj ↦ he j hj rfl
  -- The coordinates used by a name of `A`, and a good `δ`.
  obtain ⟨R, hR, hRc, -, hRW⟩ := exists_supports M hκ hωκ hG hO hA hA1
  obtain ⟨E₁, hE₁, hE₁c, hE₁E⟩ := ccc_club_contains_ground_club M _ hccc hG hE hEc
  obtain ⟨E₂, hE₂, hE₂c, hE₂R⟩ := exists_club_avoiding hκ hπ hπi hι hιi hR hRc
  obtain ⟨δ, hδ, -⟩ := (isClubIn_inter hE₁ hE₂ hE₁c hE₂c).2.1 _ omega_mem_aleph1In
  obtain ⟨hδ₁, hδ₂⟩ := ZFSet.mem_inter.mp hδ
  have hδ1 := hE₁c.1 hδ₁
  have hδM := trans hO hδ1
  have hδO : δ ⊆ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hδ1
  refine ⟨δ, hE₁E hδ₁, fun hinf ↦ ?_⟩
  have hιf := isFunction_of_isFunc hιi.1
  have hπf := isFunction_of_isFunc hπi.1
  -- The value of the real with index `(δ, k)`.
  have hidx {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : ∃ i ∈ κ, ZFSet.pair (ZFSet.pair δ k) i ∈ ι :=
    let ⟨i, hi, _⟩ := hιi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδ1, hk⟩)
    ⟨i, (ZFSet.pair_mem_prod.mp (hιi.1.1 hi)).2, hi⟩
  have hdig {i n : ZFSet.{u}} (hi : i ∈ κ) (hn : n ∈ ZFSet.omega) :
      ∃ x ∈ κ, ZFSet.pair (ZFSet.pair i n) x ∈ π :=
    let ⟨x, hx, _⟩ := hπi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)
    ⟨x, (ZFSet.pair_mem_prod.mp (hπi.1.1 hx)).2, hx⟩
  have hHit {k i n : ZFSet.{u}} (hi : i ∈ κ) (hki : ZFSet.pair (ZFSet.pair δ k) i ∈ ι)
      (hn : n ∈ ZFSet.omega) :
      Hit κ π ι B δ k n ↔ ZFSet.pair n (zfNat 1) ∈ rndReal M hκ hωκ π G i := by
    obtain ⟨x, hx, hxi⟩ := hdig hi hn
    rw [one_mem_rndReal_iff_ones M hκ hωκ hπ hπi hG hi hn hxi hx]
    constructor
    · rintro ⟨i', -, hi', x', hx', h⟩
      obtain rfl := hιf.2 _ _ _ hki hi'
      exact hπf.2 _ _ _ hxi h ▸ hx'
    · exact fun h ↦ ⟨i, hi, hki, x, h, hxi⟩
  -- The numbers chosen at `δ` whose colour is not less than `k`.
  let D (k : ZFSet.{u}) := ZFSet.sep (fun n ↦ ChosenAt Φ C A δ n ∧ ∀ j ∈ k, ¬ Hit κ π ι B δ j n)
    ZFSet.omega
  have hsplit {k m : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hD : IsInfiniteSubOmega (D k))
      (hm : m ∈ ZFSet.omega) : (∃ n ∈ D k, m ∈ n ∧ Hit κ π ι B δ k n) ∧
        ∃ n ∈ D k, m ∈ n ∧ ¬ Hit κ π ι B δ k n := by
    obtain ⟨i, hi, hki⟩ := hidx hk
    have hiM := trans hκ hi
    let W := ZFSet.sep (fun x ↦ ∀ n ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i n) x ∉ π) κ
    have hW : W ∈ M.carrier := sep_mem_of_definable (by zfdef) hκ
    have hωW : ZFSet.omega ⊆ W := fun x hx ↦
      ZFSet.mem_sep.mpr ⟨hωκ hx, fun n _ h ↦ hπω _ _ h hx⟩
    have hWκ : W ⊆ κ := ZFSet.sep_subset
    have hGW := (randomInclusion hκ hωκ hW hωW hWκ).preimage_isGeneric hG
    have hMN : M.carrier ⊆ (M.extend (randomPoset M.carrier W hW hωW) hGW).carrier :=
      subset_genericExtension _ hGW.one_mem
    have hCN := hSW O hOM (fun _ h ↦ h) W hW hωW hWκ fun z hz x hx hzx ↦
      ZFSet.mem_sep.mpr ⟨hx, fun n _ h ↦ hιS _ i n x hki h (ZFSet.mem_sep.mpr ⟨hx, z, hz, hzx⟩)⟩
    have hAN := hRW δ hδM hδO W hW hωW hWκ fun ξ hξ x hx hξx ↦
      ZFSet.mem_sep.mpr ⟨hx, fun n _ h ↦ hE₂R δ hδ₂ ξ hξ k i n x hki h hξx⟩
    have hBN := ones_mem M hW hωW hGW
    have hD' : D k ∈ (M.extend (randomPoset M.carrier W hW hωW) hGW).carrier := by
      have hωN := hMN hω
      have hκN := hMN hκ
      have hπN := hMN hπ
      have hιN := hMN hι
      have hΦN := hMN hΦ
      have hδN := hMN hδM
      have hkN := trans hωN hk
      have he : D k = ZFSet.sep (fun n ↦ (∃ s ∈ Φ, ZFSet.pair δ (ZFSet.pair n s) ∈ (C ∩ O) ∩ O ∧
          s ⊆ A ∩ δ) ∧ ∀ j ∈ k, ¬ ∃ i ∈ κ, ZFSet.pair (ZFSet.pair δ j) i ∈ ι ∧
            ∃ x ∈ ones M hW hωW ((randomInclusion hκ hωκ hW hωW hWκ).preimage G),
              ZFSet.pair (ZFSet.pair i n) x ∈ π) ZFSet.omega := by
        refine ZFSet.ext fun n ↦ ?_
        rw [ZFSet.mem_sep, ZFSet.mem_sep]
        refine and_congr_right fun hn ↦ and_congr (exists_congr fun s ↦ and_congr_right fun hs ↦ ?_)
          (forall₂_congr fun j hj ↦ not_congr ?_)
        · have hz : ZFSet.pair δ (ZFSet.pair n s) ∈ O :=
            ZFSet.pair_mem_prod.mpr ⟨hδ1, ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩⟩
          rw [ZFSet.mem_inter, ZFSet.mem_inter, and_iff_left hz, and_iff_left hz, Tr]
          exact and_congr_right fun _ ↦ ⟨fun h x hx ↦ ZFSet.mem_inter.mpr ⟨h.1 hx, h.2 hx⟩,
            fun h ↦ ⟨fun x hx ↦ (ZFSet.mem_inter.mp (h hx)).1,
              fun x hx ↦ (ZFSet.mem_inter.mp (h hx)).2⟩⟩
        · have hjω := isOrdinal_omega.isTransitive _ hk hj
          obtain ⟨i', hi', hji⟩ := hidx hjω
          obtain ⟨x, hx, hxi⟩ := hdig hi' hn
          have hne : i' ≠ i := by
            rintro rfl
            obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (hιi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hδ1, hjω⟩) _
              (ZFSet.pair_mem_prod.mpr ⟨hδ1, hk⟩) i' hi' hji hki)
            exact ZFSet.mem_irrefl _ hj
          have hxW : x ∈ W := ZFSet.mem_sep.mpr ⟨hx, fun n' hn' h ↦ hne
            (ZFSet.pair_inj.mp (hπi.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩) _
              (ZFSet.pair_mem_prod.mpr ⟨hi, hn'⟩) x hx hxi h)).1⟩
          rw [hHit hi' hji hn, one_mem_rndReal_iff M hκ hωκ hπ hπi hG hW hωW hWκ hi' hn hxi hxW]
          constructor
          · exact fun h ↦ ⟨i', hi', hji, x, h, hxi⟩
          · rintro ⟨i₂, -, hi₂, x₂, hx₂, h⟩
            obtain rfl := hιf.2 _ _ _ hji hi₂
            exact hπf.2 _ _ _ hxi h ▸ hx₂
      rw [he]
      exact sep_mem_of_definable (by zfdef) hωN
    obtain ⟨⟨n, hn, hmn, h⟩, n', hn', hmn', h'⟩ := rndReal_splits M hκ hωκ hπ hπi hG hW hωW hWκ hi
      (fun n hn h ↦ by
        obtain ⟨x, hx, hxi⟩ := hdig hi hn
        rw [apply_eq_of_mem hπf hxi] at h
        exact (ZFSet.mem_sep.mp h).2 n hn hxi) hD' hD hm
    exact ⟨⟨n, hn, hmn, (hHit hi hki (hD.1 hn)).mpr h⟩, n', hn', hmn',
      fun h ↦ h' ((hHit hi hki (hD.1 hn')).mp h)⟩
  have hinfD (k : ℕ) : IsInfiniteSubOmega (D (zfNat k)) := by
    induction k with
    | zero =>
      refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
      obtain ⟨n, hn, hmn, h⟩ := hinf m hm
      exact ⟨n, ZFSet.mem_sep.mpr ⟨hn, h, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩, hmn⟩
    | succ k ih =>
      refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
      obtain ⟨n, hn, hmn, h⟩ := (hsplit (zfNat_mem_omega k) ih hm).2
      obtain ⟨hnω, hc, hlt⟩ := ZFSet.mem_sep.mp hn
      refine ⟨n, ZFSet.mem_sep.mpr ⟨hnω, hc, fun j hj ↦ ?_⟩, hmn⟩
      rcases ZFSet.mem_insert_iff.mp (show j ∈ insert (zfNat k) (zfNat k) from hj) with rfl | hj
      · exact h
      · exact hlt j hj
  intro l hl m hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨n, hn, hmn, h⟩ := (hsplit hl (hinfD k) hm).1
  obtain ⟨hnω, hc, hlt⟩ := ZFSet.mem_sep.mp hn
  exact ⟨n, hnω, hmn, (hcm hδ1 hnω hl).mpr (.inl ⟨h, hlt⟩), hc⟩

/-- The splitting diamond holds after adding `ℵ₂` random reals to any transitive model. -/
theorem _root_.TopologyByExample.Forcing.randomAleph2_splittingDiamondIn (M : CTM.{u})
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomAleph2 M) G) :
    SplittingDiamondIn (M.extend _ hG).carrier :=
  randomPoset_splittingDiamondIn M aleph2In_mem _ isCardinalIn_aleph2In
    (mem_cardSuccIn_of_isOrdinal aleph1In_mem isOrdinal_aleph1In) hG

end TopologyByExample.Forcing.RandomDiamond
