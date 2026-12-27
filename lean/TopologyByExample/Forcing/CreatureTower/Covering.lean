/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Laver.Decision
import TopologyByExample.Forcing.Model.DependentChoice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Nodes
import TopologyByExample.Forcing.Universe.AllLargePower
import TopologyByExample.Forcing.Universe.QSet

/-!
# The tower number and coverings by meagre sets

If `cov(ℳ) = ℵ₁`, then `𝔱 = ℵ₁`. Suppose that `𝔱 > ℵ₁` and let `ℵ₁` nowhere dense trees be given.
For finitely many of them and each `m` there is a finite binary string `w` such that no real which
agrees with `w` from `m` onwards is a branch of one of these trees. We take a pseudo-intersection of
the sets of all such pairs of `w` and `m`. It has a sequence of members for which the intervals
from `m` to the length of `w` are disjoint. A real which agrees with all of them is not a branch of
any of the trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Covering

namespace CreatureTower

private theorem avoids_extend {T : ZFSet.{u}} {x y : ℕ → Bool} {K L m m' : ℕ}
    (h : Avoids T (zfNat m') (str x K)) (hKL : K ≤ L) (hm : m ≤ m')
    (hxy : ∀ i < K, m' ≤ i → y i = x i) : Avoids T (zfNat m) (str y L) := by
  refine fun v hv hvy ↦ h v hv fun i hi c _ hic ↦ ?_
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain ⟨hiK, rfl⟩ := pair_mem_str.mp hic
  obtain ⟨c', hc', hv', he⟩ := hvy _ hi _ (bit_mem (y i))
    (pair_mem_str.mpr ⟨hiK.trans_le hKL, rfl⟩)
  refine ⟨c', hc', hv', fun hmi ↦ ?_⟩
  have hmi := zfNat_subset_iff.mp hmi
  rw [he (zfNat_subset_iff.mpr (hm.trans hmi)), hxy i hiK hmi]

/-- One string leaves finitely many nowhere dense trees. -/
private theorem exists_avoids_finite {J : Set ZFSet.{u}} (hJ : J.Finite)
    (h : ∀ T ∈ J, IsNowhereDenseTree T) (m : ℕ) :
    ∃ (x : ℕ → Bool) (L : ℕ), m ≤ L ∧ ∀ T ∈ J, Avoids T (zfNat m) (str x L) := by
  induction J, hJ using Set.Finite.induction_on with
  | empty => exact ⟨fun _ ↦ false, m, le_rfl, fun _ h ↦ h.elim⟩
  | @insert T s _ _ ih =>
    obtain ⟨x, L, hmL, hx⟩ := ih fun T hT ↦ h T (.inr hT)
    obtain ⟨w, hw, hwT⟩ := exists_avoids (h T (.inl rfl)) L
    obtain ⟨z, K, rfl⟩ := exists_str hw
    let y (i : ℕ) : Bool := if i < L then x i else z i
    refine ⟨y, max L K, hmL.trans (le_max_left _ _), fun T' hT' ↦ ?_⟩
    rcases hT' with rfl | hT'
    · exact avoids_extend hwT (le_max_right _ _) hmL fun i _ hi ↦ by simp [y, not_lt.mpr hi]
    · exact avoids_extend (hx T' hT') (le_max_left _ _) le_rfl fun i hi _ ↦ by simp [y, hi]

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The code `k` of a string and a number, at least `n`, is good for the trees in `J`. -/
private def Good (j J n k : ZFSet.{u}) : Prop :=
  ∃ w ∈ rndBinSeqs.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair w m) k ∈ j ∧ n ⊆ m ∧
    ∀ T ∈ J, Avoids T m w

/-- The string with code `k` ends before the number with code `k'`. -/
private def Before (j k k' : ZFSet.{u}) : Prop :=
  k ∈ k' ∧ ∀ w ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair w m) k ∈ j →
    ∀ w' ∈ rndBinSeqs.{u}, ∀ m' ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair w' m') k' ∈ j →
      m ⊆ m' ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ c ∈ zfNat.{u} 2, ZFSet.pair i c ∈ w → i ∈ m'

private theorem definable_avoids : Definable3 M Avoids := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h2 : zfNat.{u} 2 ∈ M := trans hω (zfNat_mem_omega 2)
  unfold Avoids
  zfdef

private theorem exists_infinite_good (ht : ¬ TowerNumberEqAleph1In M) {ℱ j : ZFSet.{u}}
    (hℱ : ℱ ∈ M) (hc : HasInjectionIn M ℱ (aleph1In M)) (hn : ∀ T ∈ ℱ, IsNowhereDenseTree T)
    (hj : j ∈ M) (hji : IsInjection (ZFSet.prod rndBinSeqs ZFSet.omega) ZFSet.omega j) :
    ∃ S ∈ M, IsInfiniteSubOmega S ∧ ∀ J ∈ M, J ⊆ ℱ → IsFiniteIn M J → ∀ n ∈ ZFSet.omega,
      ∃ N ∈ ZFSet.omega, ∀ k ∈ S, N ∈ k → Good j J n k := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1 := aleph1In_mem (M := M)
  let F := finSubsetsIn M ℱ
  have hF : F ∈ M := finSubsetsIn_mem hℱ
  have hFm (J : ZFSet.{u}) : J ∈ F ↔ J ∈ M ∧ J ⊆ ℱ ∧ IsFiniteIn M J := mem_finSubsetsIn hℱ
  let I := ZFSet.prod F ZFSet.omega
  have hI : I ∈ M := prod_mem hF hω
  have hIc : HasInjectionIn M I (aleph1In M) := hasInjectionIn_trans hI (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map hF hω h1 h1 (hasInjectionIn_finSubsetsIn hℱ h1
      isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hc)
        (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  let Z := ZFSet.pairSep (fun z k ↦ ∃ J ∈ F, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair J n ∧
    Good j J n k) I ZFSet.omega
  have hZ : Z ∈ M := pairSep_mem (by unfold Good; zfdef [definable_avoids]) hI hω
  have hZi {J n k : ZFSet.{u}} : ZFSet.pair (ZFSet.pair J n) k ∈ Z ↔
      J ∈ F ∧ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧ Good j J n k := by
    constructor
    · intro h
      obtain ⟨_, -, _, hk, he, J', hJ, n', hn, hz, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
      exact ⟨hJ, hn, hk, h⟩
    · rintro ⟨hJ, hn, hk, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hJ, hn⟩, k, hk, rfl, J, hJ, n, hn,
        rfl, h⟩
  have h0 : ∅ ∈ F := (hFm ∅).mpr ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
  have hinf : ∀ z ∈ I, ∀ N ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, N ∈ k ∧ ZFSet.pair z k ∈ Z := by
    intro z hz N hN
    obtain ⟨J, hJ, n, hn', rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨-, hJs, hJf⟩ := (hFm J).mp hJ
    -- Infinitely many numbers give infinitely many codes.
    have hex (i : ℕ) : ∃ (k : ℕ), ∃ w ∈ rndBinSeqs.{u},
        ZFSet.pair (ZFSet.pair w (zfNat (n + i))) (zfNat k) ∈ j ∧
          ∀ T ∈ J, Avoids T (zfNat (n + i)) w := by
      obtain ⟨x, L, -, h⟩ := exists_avoids_finite hJf.finite (fun T hT ↦ hn T (hJs hT)) (n + i)
      obtain ⟨k, hk, -⟩ := hji.1.2 _ (ZFSet.pair_mem_prod.mpr
        ⟨str_mem x L, zfNat_mem_omega (n + i)⟩)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hji.1.1 hk)).2
      exact ⟨k, _, str_mem x L, hk, h⟩
    choose k w hw hk hT using hex
    have hinj : Function.Injective k := fun i i' he ↦ by
      have h := hji.2 _ (ZFSet.pair_mem_prod.mpr ⟨hw i, zfNat_mem_omega _⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hw i', zfNat_mem_omega _⟩) _ (zfNat_mem_omega _) (hk i)
          (he ▸ hk i')
      have := zfNat_injective (ZFSet.pair_inj.mp h).2
      omega
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := (Set.infinite_range_of_injective hinj).exists_gt N
    exact ⟨_, zfNat_mem_omega (k i), zfNat_mem_iff.mpr hi, hZi.mpr ⟨hJ, hn', zfNat_mem_omega _,
      w i, hw i, _, zfNat_mem_omega (n + i), hk i, zfNat_subset_iff.mpr (by omega), hT i⟩⟩
  have hdir : ∀ z ∈ I, ∀ z' ∈ I, ∃ y ∈ I, ∀ k, ZFSet.pair y k ∈ Z →
      ZFSet.pair z k ∈ Z ∧ ZFSet.pair z' k ∈ Z := by
    intro z hz z' hz'
    obtain ⟨J, hJ, n, hn', rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨J', hJ', n', hn'', rfl⟩ := ZFSet.mem_prod.mp hz'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
    obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn''
    obtain ⟨hJM, hJs, hJf⟩ := (hFm J).mp hJ
    obtain ⟨hJM', hJs', hJf'⟩ := (hFm J').mp hJ'
    refine ⟨ZFSet.pair (J ∪ J') (zfNat (max n n')), ZFSet.pair_mem_prod.mpr ⟨(hFm _).mpr
      ⟨union_mem hJM hJM', fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ hJs h) fun h ↦ hJs' h,
        isFiniteIn_union hJM hJM' hJf hJf'⟩, zfNat_mem_omega _⟩, fun k hk ↦ ?_⟩
    obtain ⟨-, -, hk, w, hw, m, hm, hwk, hnm, h⟩ := hZi.mp hk
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hnm := zfNat_subset_iff.mp hnm
    exact ⟨hZi.mpr ⟨hJ, hn', hk, w, hw, _, hm, hwk, zfNat_subset_iff.mpr (by omega),
        fun T hT ↦ h T (ZFSet.mem_union.mpr (.inl hT))⟩,
      hZi.mpr ⟨hJ', hn'', hk, w, hw, _, hm, hwk, zfNat_subset_iff.mpr (by omega),
        fun T hT ↦ h T (ZFSet.mem_union.mpr (.inr hT))⟩⟩
  obtain ⟨S, hS, hSi, hSJ⟩ := exists_pseudoIntersection_of_not_towerNumberEqAleph1In ht hI hIc
    ⟨_, ZFSet.pair_mem_prod.mpr ⟨h0, ZFSet.omega_zero⟩⟩ hZ hinf hdir
  refine ⟨S, ((mem_powersetIn hω).mp hS).1, hSi, fun J hJ hJs hJf n hn ↦ ?_⟩
  obtain ⟨N, hN, h⟩ := hSJ _ (ZFSet.pair_mem_prod.mpr ⟨(hFm J).mpr ⟨hJ, hJs, hJf⟩, hn⟩)
  exact ⟨N, hN, fun k hk hNk ↦ (hZi.mp (h k hk hNk)).2.2.2⟩

/-- The value at `i` is one in a string whose code is a value of `f`. -/
private def One (j f i : ZFSet.{u}) : Prop :=
  ∃ k ∈ ran f, ∃ w ∈ rndBinSeqs.{u}, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair w m) k ∈ j ∧
    m ⊆ i ∧ ZFSet.pair i (zfNat 1) ∈ w

/-- A real of the model which agrees with infinitely many good strings. -/
private theorem exists_real {j S : ZFSet.{u}} (hj : j ∈ M)
    (hji : IsInjection (ZFSet.prod rndBinSeqs ZFSet.omega) ZFSet.omega j) (hS : S ∈ M)
    (hSi : IsInfiniteSubOmega S) (hgood : ∀ n ∈ ZFSet.omega, ∃ N ∈ ZFSet.omega, ∀ k ∈ S, N ∈ k →
      Good j ∅ n k) :
    ∃ x ∈ cantorRealsIn M, ∀ N ∈ ZFSet.omega, ∃ k ∈ S, N ∈ k ∧ ∀ w ∈ rndBinSeqs.{u},
      ∀ m ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair w m) k ∈ j →
        ∀ i ∈ ZFSet.omega, ∀ c ∈ zfNat.{u} 2, m ⊆ i → ZFSet.pair i c ∈ w → ZFSet.pair i c ∈ x := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2 : zfNat.{u} 2 ∈ M := trans hω (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ M := trans hω (zfNat_mem_omega 1)
  have h0 := empty_mem M
  have huniq {w m w' m' k : ZFSet.{u}} (hw : w ∈ rndBinSeqs) (hm : m ∈ ZFSet.omega)
      (hw' : w' ∈ rndBinSeqs) (hm' : m' ∈ ZFSet.omega) (h : ZFSet.pair (ZFSet.pair w m) k ∈ j)
      (h' : ZFSet.pair (ZFSet.pair w' m') k ∈ j) : w = w' ∧ m = m' :=
    ZFSet.pair_inj.mp (hji.2 _ (ZFSet.pair_mem_prod.mpr ⟨hw, hm⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hw', hm'⟩) k (ZFSet.pair_mem_prod.mp (hji.1.1 h)).2 h h')
  -- The members of `S` which are codes.
  let A := ZFSet.sep (fun k ↦ ∃ w ∈ rndBinSeqs.{u}, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair w m) k ∈ j) S
  have hA : A ∈ M := sep_mem_of_definable (by zfdef) hS
  obtain ⟨N₀, hN₀, hg₀⟩ := hgood _ ZFSet.omega_zero
  obtain ⟨a, ha, haN⟩ := hSi.2 N₀ hN₀
  obtain ⟨w₁, hw₁, m₁, hm₁, h₁, -⟩ := hg₀ a ha haN
  obtain ⟨f, hf, hfS, -, hfs⟩ := exists_sequence_of_definable hA
    (ZFSet.mem_sep.mpr ⟨ha, w₁, hw₁, m₁, hm₁, h₁⟩)
    (R := fun _ k k' ↦ Before j k k') (by unfold Before; zfdef) fun _ _ k hk ↦ by
      obtain ⟨hk, w, hw, m, hm, h⟩ := ZFSet.mem_sep.mp hk
      obtain ⟨y, L, rfl⟩ := exists_str hw
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨N, hN, hNg⟩ := hgood _ (zfNat_mem_omega (max m L))
      obtain ⟨K, hK, hKmax⟩ := omega_max hN (hSi.1 hk)
      obtain ⟨k', hk', hKk⟩ := hSi.2 K hK
      obtain ⟨hNk, hkk⟩ := hKmax k' (hSi.1 hk') hKk
      obtain ⟨w₀, hw₀, m₀, hm₀, h₀, hbm, -⟩ := hNg k' hk' hNk
      refine ⟨k', ZFSet.mem_sep.mpr ⟨hk', w₀, hw₀, m₀, hm₀, h₀⟩, hkk,
        fun w' hw' m' hm' h' w'' hw'' m'' hm'' h'' ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := huniq hw'' hm'' hw₀ hm₀ h'' h₀
      obtain ⟨rfl, rfl⟩ := huniq hw' hm' hw hm h' h
      refine ⟨fun z hz ↦ hbm (zfNat_subset_iff.mpr (le_max_left _ _) hz), fun i hi c _ hic ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact hbm (zfNat_mem_iff.mpr ((pair_mem_str.mp hic).1.trans_le (le_max_right _ _)))
  have hvA (n : ℕ) : apply f (zfNat n) ∈ A := apply_mem_codomain hfS (zfNat_mem_omega n)
  have hv (n : ℕ) : ZFSet.pair (zfNat n) (apply f (zfNat n)) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hfS) ((dom_eq_of_isFunc hfS).symm ▸ zfNat_mem_omega n)
  have hex (n : ℕ) : ∃ (k m : ℕ), ∃ w ∈ rndBinSeqs.{u}, apply f (zfNat n) = zfNat k ∧
      ZFSet.pair (ZFSet.pair w (zfNat m)) (zfNat k) ∈ j := by
    obtain ⟨hk, w, hw, m, hm, h⟩ := ZFSet.mem_sep.mp (hvA n)
    obtain ⟨k, hk⟩ := mem_omega_iff.mp (hSi.1 hk)
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨k, m, w, hw, hk, hk ▸ h⟩
  choose k m w hw hk hj' using hex
  have hs (n : ℕ) : Before j (zfNat (k n)) (zfNat (k (n + 1))) := by
    have := hfs _ (zfNat_mem_omega n)
    rwa [hk n, show insert (zfNat n) (zfNat n) = zfNat (n + 1) from rfl, hk (n + 1)] at this
  have hkm : StrictMono k := strictMono_nat_of_lt_succ fun n ↦ zfNat_mem_iff.mp (hs n).1
  have hs' (n : ℕ) := (hs n).2 _ (hw n) _ (zfNat_mem_omega _) (hj' n) _ (hw (n + 1)) _
    (zfNat_mem_omega _) (hj' (n + 1))
  have hmm : Monotone m := monotone_nat_of_le_succ fun n ↦ zfNat_subset_iff.mp (hs' n).1
  -- Each string ends before all later numbers.
  have hlate {n n' i : ℕ} (hn : n < n') {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2)
      (h : ZFSet.pair (zfNat i) c ∈ w n) : i < m n' :=
    (zfNat_mem_iff.mp ((hs' n).2 _ (zfNat_mem_omega i) c hc h)).trans_le (hmm hn)
  have hone : Definable1 M (One j f) := by
    have hr := ran_mem hf
    unfold One
    zfdef
  let Q (i c : ZFSet.{u}) := (One j f i ∧ c = zfNat 1) ∨ (¬ One j f i ∧ c = ∅)
  have hQ {i c} : ZFSet.pair i c ∈ ZFSet.pairSep Q ZFSet.omega (zfNat 2) ↔
      i ∈ ZFSet.omega ∧ c ∈ zfNat.{u} 2 ∧ Q i c := by
    constructor
    · intro h
      obtain ⟨_, hi, _, hc, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, hc, h⟩
    · exact fun ⟨hi, hc, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hi, _, hc, rfl, h⟩
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff (m := 0).mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  refine ⟨ZFSet.pairSep Q ZFSet.omega (zfNat 2), mem_cantorRealsIn.mpr
    ⟨pairSep_mem (by unfold Q; zfdef [hone]) hω h2, fun z hz ↦ ?_, fun i hi ↦ ?_⟩,
      fun N hN ↦ ?_⟩
  · obtain ⟨i, hi, c, hc, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hc⟩
  · by_cases h : One j f i
    · exact ⟨_, hQ.mpr ⟨hi, h12, .inl ⟨h, rfl⟩⟩, fun c hc ↦
        ((hQ.mp hc).2.2.resolve_right fun h' ↦ h'.1 h).2⟩
    · exact ⟨_, hQ.mpr ⟨hi, h02, .inr ⟨h, rfl⟩⟩, fun c hc ↦
        ((hQ.mp hc).2.2.resolve_left fun h' ↦ h h'.1).2⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hN
    refine ⟨_, (hk (n + 1)) ▸ (ZFSet.mem_sep.mp (hvA (n + 1))).1,
      zfNat_mem_iff.mpr (hkm.le_apply (x := n + 1)), fun w' hw' m' hm' h i hi c hc hmi hic ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := huniq hw' hm' (hw _) (zfNat_mem_omega _) h (hj' (n + 1))
    refine hQ.mpr ⟨hi, hc, ?_⟩
    obtain ⟨c, hc2, rfl⟩ := mem_zfNat_nat_iff.mp hc
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain rfl | rfl : c = 1 ∨ c = 0 := by omega
    · exact .inl ⟨⟨_, mem_ran.mpr ⟨_, hk (n + 1) ▸ hv (n + 1)⟩, _, hw _, _, zfNat_mem_omega _,
        hj' (n + 1), hmi, hic⟩, rfl⟩
    · refine .inr ⟨?_, rfl⟩
      rintro ⟨k', hk', w', hw', m', hm', h', hmi', hi1⟩
      obtain ⟨n', hn'⟩ := mem_ran.mp hk'
      obtain ⟨n', rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfS.1 hn')).1
      obtain rfl : k' = zfNat (k n') :=
        ((isFunction_of_isFunc hfS).2 _ _ _ hn' (hv n')).trans (hk n')
      obtain ⟨rfl, rfl⟩ := huniq hw' hm' (hw _) (zfNat_mem_omega _) h' (hj' n')
      have hmi := zfNat_subset_iff.mp hmi
      have hmi' := zfNat_subset_iff.mp hmi'
      rcases lt_trichotomy n' (n + 1) with hlt | rfl | hlt
      · have := hlate hlt h12 hi1
        omega
      · obtain ⟨l, -, hwf⟩ := mem_finSeqs.mp (hw (n + 1))
        have := zfNat_injective ((isFunction_of_isFunc hwf).2 _ _ _ hi1 hic)
        omega
      · have := hlate hlt hc hic
        omega

/-- **The tower number and coverings.** If `cov(ℳ) = ℵ₁`, then `𝔱 = ℵ₁`. -/
theorem towerNumberEqAleph1In_of_meagreCoveringEqAleph1In
    (h : MeagreCoveringEqAleph1In M) : TowerNumberEqAleph1In M := by
  by_contra ht
  obtain ⟨ℱ, hℱ, hc, hn, hcov⟩ := h
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨j, hj, hji⟩ := isCountableIn_prod hB hω isCountableIn_rndBinSeqs isCountableIn_omega
  obtain ⟨S, hS, hSi, hSJ⟩ := exists_infinite_good ht hℱ hc hn hj hji
  obtain ⟨x, hx, hxS⟩ := exists_real hj hji hS hSi
    (hSJ ∅ (empty_mem M) (ZFSet.empty_subset _) isFiniteIn_empty)
  obtain ⟨T, hT, hxT⟩ := hcov x hx
  have hTM := trans hℱ hT
  have hxf := (mem_cantorRealsIn.mp hx).2
  have hTf : IsFiniteIn M {T} := by
    have := isFiniteIn_insert (M := M) hTM (empty_mem M) isFiniteIn_empty
    simpa using this
  obtain ⟨N, hN, h⟩ := hSJ {T} (singleton_mem hTM)
    (fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hT) hTf _ ZFSet.omega_zero
  obtain ⟨k, hk, hNk, hkx⟩ := hxS N hN
  obtain ⟨w, hw, m, hm, hwk, -, hav⟩ := h k hk hNk
  obtain ⟨y, L, rfl⟩ := exists_str hw
  obtain ⟨v, hv, hvx, hd⟩ := PartitionForcing.exists_node hxf L
  obtain ⟨t, ht, htv, htT⟩ := hav T (ZFSet.mem_singleton.mpr rfl) v hv fun i hi c hc hic ↦ by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have hiL := (pair_mem_str.mp hic).1
    obtain ⟨c', hc'⟩ := mem_dom.mp (hd.symm ▸ zfNat_mem_iff.mpr hiL : zfNat i ∈ dom v)
    exact ⟨c', (ZFSet.pair_mem_prod.mp (hxf.1 (hvx hc'))).2, hc', fun hmi ↦
      (isFunction_of_isFunc hxf).2 _ _ _ (hvx hc') (hkx _ hw m hm hwk _ hi c hc hmi hic)⟩
  exact htT (hxT t ht (htv.trans hvx))

end CreatureTower

end TopologyByExample.Forcing
