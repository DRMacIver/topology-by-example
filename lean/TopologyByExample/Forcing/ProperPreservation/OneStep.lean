/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Iterate
public import TopologyByExample.Forcing.TreeIteration.Basic
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.SetTheory.Cardinal.NatCard
import all TopologyByExample.Forcing.PartitionForcing.OneStepSlalom

/-!
# Single posets with the Laver property

Let `Q` be a tree poset with fusion, in which a condition can be refined, keeping its `j`-th
level, so that only a bounded number of colours of a given finite colouring of an antichain
remain. Then `Q` has the Laver property. We colour an antichain deciding a finite block of values
of a function by the block decided. The lengths of the blocks are chosen along a fusion sequence:
once the width of the slalom is above the bound for level `j`, blocks of any length can be treated
at that level. This applies to Laver, Miller and Mathias forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

section Reduction

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- A poset has the Laver property if below each condition a table with values in finite sets
hits a slalom of each width. -/
theorem HasLaverProperty.of_hit
    (h : ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width V c γ → Grows c → (∀ n, 1 ≤ c n) →
      ∀ X p D F, F ∈ V → (∀ n, (slice F n).Finite) → Table Q p X D →
        (∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F) → p ∈ Q.P →
          ∃ q, Q.Le q p ∧ ∃ S, Slim V X c S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n) :
    HasLaverProperty Q := by
  intro G hG c γ hc hg h1 X hX F hF hFX hFin f hf hfun hfF
  let B := ZFSet.pairSep (fun n a ↦ ∃ x ∈ X, a = ZFSet.pair Q.one x ∧ ZFSet.pair n x ∈ F)
    ZFSet.omega (ZFSet.prod Q.P X)
  have h1V := Q.one_mem
  have hB : B ∈ V := pairSep_mem (by zfdef) omega_mem (prod_mem Q.P_mem hX)
  have hBi {n v x} (h : ZFSet.pair n (ZFSet.pair v x) ∈ B) : ZFSet.pair n x ∈ F := by
    obtain ⟨_, -, _, -, heq, x', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
    exact h
  obtain ⟨p, hp, D, hD, hDB, hs⟩ := exists_boundedTable hG hX hB hf hfun fun n x hx ↦ by
    obtain ⟨hn, hx'⟩ := ZFSet.pair_mem_prod.mp (hfun.1 hx)
    exact ⟨Q.one, hG.one_mem, ZFSet.mem_pairSep.mpr ⟨_, hn, _,
      ZFSet.pair_mem_prod.mpr ⟨Q.one_mem_P, hx'⟩, rfl, x, hx', rfl, hfF hx⟩⟩
  have hh := hD.definable_hit
  have hsl := definable_slim hc hX
  obtain ⟨q, hq, ⟨S, -, hS, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ V, Slim V X c S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, S, hS, h⟩ := h c γ hc hg h1 X v D F hF hFin (hD.below hvp)
        (fun s n x hx ↦ by
          obtain ⟨v, -, hv, -⟩ := hDB s n x hx
          exact hBi hv) hv
      exact ⟨q, hq.mem_left, hq, S, hS.mem, hS, h⟩)
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hD.captured hS.mem hG hfun hs hq (hhit n hn) hz

end Reduction

section Tree

variable [TreeIteration.{u}] {V : Set ZFSet.{u}} [TransitiveModel V]
  {X D F T T' p E : ZFSet.{u}} {c : ℕ → ℕ} {ρ : ZFSet.{u}}

/-- The bounded test for a fusion comparison. -/
private def AtLevel (n R T : ZFSet.{u}) : Prop := TreeIteration.test (treeParams n R T)

private theorem definable_atLevel : Definable3 V (AtLevel.{u}) := by
  let e : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0
  have h := (TreeIteration.pure.{u}.reindex e).toDefinable3 (M := V)
    [ZFSet.omega, finSeqs ZFSet.omega] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [omega_mem, finSeqs_mem_of_mem omega_mem])
  refine h.of_iff fun ρ _ ↦ iff_of_eq (congrArg TreeIteration.test (funext fun i ↦ ?_))
  rcases i with _ | _ | _ | _ | i <;> rfl

private theorem atLevel_iff {n R T : ZFSet.{u}} (hR : R ∈ (TreeIteration.poset V).P)
    (hT : T ∈ (TreeIteration.poset V).P) : AtLevel n R T ↔ TreeIteration.leAt V n R T :=
  TreeIteration.test_iff hR hT

/-- A finite block of values can be put into few sets, keeping a level of the condition. -/
private theorem exists_block (hF : ∀ n, (slice F n).Finite)
    (hD : Table (TreeIteration.poset V) p X D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    (hT : (TreeIteration.poset V).Le T p) (j m : ℕ) :
    ∃ S, TreeIteration.leAt V (zfNat j) S T ∧ ∃ E ∈ V, E ⊆ ZFSet.prod ZFSet.omega X ∧
      ∀ n < m, (slice E n).encard ≤ TreeIteration.width.{u} j ∧
        Hit (TreeIteration.poset V) D S E (zfNat n) := by
  classical
  let Q := TreeIteration.poset V
  have hP := Q.P_mem
  have hX := hD.set
  have hDm := hD.mem
  have hmV : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  -- an antichain deciding the block
  let R s := ∀ i ∈ zfNat.{u} m, ∃ x ∈ X, ZFSet.pair s (ZFSet.pair i x) ∈ D
  let Y := ZFSet.sep R Q.P
  have hY : Y ∈ V := sep_mem_of_definable (by unfold R; zfdef) hP
  obtain ⟨A, hA, hAY, hmax⟩ := exists_max_antichain_in_subset Q hY ZFSet.sep_subset
  obtain ⟨hAV, hAa⟩ := (mem_antichainsIn Q).mp hA
  have hpre : IsPredenseBelow Q A T := fun r hr ↦ by
    obtain ⟨t, ht, h⟩ := hD.decide_many (hr.trans hT) m
    obtain ⟨a, ha, u, hu, hut, hua⟩ := hmax t (ZFSet.mem_sep.mpr ⟨ht.mem_left, fun i hi ↦ by
      obtain ⟨i, him, rfl⟩ := mem_zfNat_nat_iff.mp hi
      obtain ⟨x, hx⟩ := h i him
      exact ⟨x, (hD.sub _ _ _ hx).2.2, hx⟩⟩)
    exact ⟨a, ha, u, hu, hut.trans ht, hua⟩
  -- the colours
  let C : Set (Fin m → ZFSet.{u}) := Set.pi Set.univ fun n ↦ slice F n
  have hC : C.Finite := by
    simpa [C, Set.pi] using Set.Finite.pi' fun n : Fin m ↦ hF n
  have := hC.to_subtype
  let K := Nat.card C
  let e : C ≃ Fin K := _root_.Finite.equivFin C
  let g (i : Fin K) : Fin m → ZFSet.{u} := (e.symm i).val
  let D' (i : Fin K) := ZFSet.sep (fun a ↦ ∀ n : Fin m,
    ZFSet.pair a (ZFSet.pair (zfNat n) (g i n)) ∈ D) A
  have hdec {a} (ha : a ∈ A) : ∃ i, a ∈ D' i := by
    have h := (ZFSet.mem_sep.mp (hAY ha)).2
    choose x hxX hx using fun n : Fin m ↦ h (zfNat n) (mem_zfNat_nat_iff.mpr ⟨n, n.isLt, rfl⟩)
    refine ⟨e ⟨x, fun n _ ↦ hDF _ _ _ (hx n)⟩, ZFSet.mem_sep.mpr ⟨ha, fun n ↦ ?_⟩⟩
    simpa [g] using hx n
  have hD' (i) : D' i ∈ V := by
    by_cases hg : ∀ n, g i n ∈ X
    · obtain ⟨a, ha, hai⟩ := finite_mem (V := V)
        (Set.finite_range fun n : Fin m ↦ ZFSet.pair (zfNat.{u} n) (g i n)) (by
          rintro _ ⟨n, rfl⟩
          exact pair_mem (trans omega_mem (zfNat_mem_omega _)) (trans hX (hg n)))
      have hd : Definable1 V fun s ↦ ∀ z ∈ a, ZFSet.pair s z ∈ D := by zfdef
      refine Eq.mp (congrArg (· ∈ V) ?_) (sep_mem_of_definable hd hAV)
      ext s
      simp only [D', ZFSet.mem_sep, hai, Set.forall_mem_range]
    · refine Eq.mp (congrArg (· ∈ V) ?_) (empty_mem V)
      refine (ZFSet.eq_empty _).mpr (fun s hs ↦ hg fun n ↦ ?_) |>.symm
      exact (hD.sub _ _ _ ((ZFSet.mem_sep.mp hs).2 n)).2.2
  obtain ⟨S, hS, _, -, -, f, hf⟩ := TreeIteration.narrow hT.mem_left j hAV hAa hpre D' hD'
    (fun _ ↦ ZFSet.sep_subset) fun a ha ↦ hdec ha
  -- the values which remain
  let E' : Set ZFSet.{u} := {z | ∃ (n : Fin m) (i : Fin (TreeIteration.width.{u} j)),
    g (f i) n ∈ X ∧ z = ZFSet.pair (zfNat n) (g (f i) n)}
  have hE' : E'.Finite := (Set.finite_range fun q : Fin m × Fin (TreeIteration.width.{u} j) ↦
    ZFSet.pair (zfNat.{u} q.1) (g (f q.2) q.1)).subset fun z ⟨n, i, _, hz⟩ ↦ ⟨(n, i), hz.symm⟩
  obtain ⟨E, hE, hEi⟩ := finite_mem (V := V) hE' (by
    rintro _ ⟨n, i, h, rfl⟩
    exact pair_mem (trans omega_mem (zfNat_mem_omega _)) (trans hX h))
  refine ⟨S, hS, E, hE, fun z hz ↦ ?_, fun n hn ↦ ⟨?_, fun s hs ↦ ?_⟩⟩
  · obtain ⟨n, i, h, rfl⟩ := (hEi z).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, h⟩
  · have hsub : slice E n ⊆ Set.range fun i : Fin (TreeIteration.width.{u} j) ↦
        g (f i) ⟨n, hn⟩ := fun x hx ↦ by
      obtain ⟨n', i, h, he⟩ := (hEi _).mp hx
      obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl : n = n' := zfNat_injective h₁
      exact ⟨i, rfl⟩
    refine (Set.encard_le_encard hsub).trans ?_
    rw [← Set.image_univ]
    refine (Set.encard_image_le _ _).trans ?_
    simp
  · have hSl := TreeIteration.le hS
    obtain ⟨a, ha, t, ht, hts, hta⟩ := hpre s (hs.trans hSl)
    obtain ⟨-, i, hi⟩ := hf a ha ⟨t, ht, hts.trans hs, hta⟩
    have hx := (ZFSet.mem_sep.mp hi).2 ⟨n, hn⟩
    exact ⟨t, hts, _, hD.down _ _ _ _ hx hta,
      (hEi _).mpr ⟨⟨n, hn⟩, i, (hD.sub _ _ _ hx).2.2, rfl⟩⟩

/-- The block from `m` to `m'` is put into the slalom `E` of width `ρ` below `S`. -/
private def Blk (V : Set ZFSet.{u}) [TransitiveModel V] (X D ρ m m' S E : ZFSet.{u}) : Prop :=
  ∀ n ∈ m', n ∉ m → (∃ y ∈ TransitiveModel.powersetIn V X, Narrow V ρ n y ∧
    ∀ x ∈ X, ZFSet.pair n x ∈ E → x ∈ y) ∧ Hit (TreeIteration.poset V) D S E n

/-- From `m` on, blocks of any length can be treated at level `j`. -/
private def Ready (V : Set ZFSet.{u}) [TransitiveModel V] (X D ρ p j m : ZFSet.{u}) : Prop :=
  ∀ T ∈ (TreeIteration.poset V).P, (TreeIteration.poset V).Le T p → ∀ m' ∈ ZFSet.omega.{u},
    ∃ S ∈ (TreeIteration.poset V).P, AtLevel j S T ∧
      ∃ E ∈ TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X), Blk V X D ρ m m' S E

private theorem exists_ready (hc : Width V c ρ) (hg : Grows c) (hF : ∀ n, (slice F n).Finite)
    (hD : Table (TreeIteration.poset V) p X D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F) (j k : ℕ) :
    ∃ m, k < m ∧ Ready V X D ρ p (zfNat j) (zfNat m) := by
  have hX := hD.set
  obtain ⟨m, hm⟩ := hg (TreeIteration.width.{u} j)
  refine ⟨max m (k+1), by omega, fun T _ hT m' hm' ↦ ?_⟩
  obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
  obtain ⟨S, hS, E, hE, hEX, h⟩ := exists_block hF hD hDF hT j m'
  have hSl := TreeIteration.le hS
  refine ⟨S, hSl.mem_left, (atLevel_iff hSl.mem_left hSl.mem_right).mpr hS, E,
    (mem_powersetIn (prod_mem omega_mem hX)).mpr ⟨hE, hEX⟩, fun n hn hnm ↦ ?_⟩
  obtain ⟨n, hn', rfl⟩ := mem_zfNat_nat_iff.mp hn
  have hmn : m ≤ n := by
    by_contra h'
    exact hnm (mem_zfNat_nat_iff.mpr ⟨n, by omega, rfl⟩)
  obtain ⟨hs, hh⟩ := h n hn'
  obtain ⟨y, hy, hyE⟩ := slice_mem (V := V) hX hEX
    (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) hs))
  refine ⟨⟨y, hy, (narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mpr ?_, fun x _ ↦
    (hyE x).mpr⟩, hh⟩
  exact (Set.encard_le_encard fun x hx ↦ (hyE x).mp hx).trans
    (hs.trans (by exact_mod_cast hm n hmn))

/-- A fusion sequence treating successive blocks. -/
private theorem exists_blocks (hc : Width V c ρ) (hg : Grows c) (hF : ∀ n, (slice F n).Finite)
    (hD : Table (TreeIteration.poset V) p X D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    (hp : p ∈ (TreeIteration.poset V).P) :
    ∃ (h : ZFSet.{u}) (a e : ℕ → ZFSet.{u}) (μ : ℕ → ℕ), h ∈ V ∧
      ZFSet.IsFunc ZFSet.omega (ZFSet.prod (TreeIteration.poset V).P (ZFSet.prod ZFSet.omega
        (TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X)))) h ∧
      (∀ i, apply h (zfNat i) = ZFSet.pair (a i) (ZFSet.pair (zfNat (μ i)) (e i))) ∧
      (TreeIteration.poset V).Le (a 0) p ∧
      (∀ n < μ 0, ∃ x, ZFSet.pair (a 0) (ZFSet.pair (zfNat n) x) ∈ D) ∧
      ∀ i, TreeIteration.leAt V (zfNat i) (a (i+1)) (a i) ∧ μ i < μ (i+1) ∧
        Blk V X D ρ (zfNat (μ i)) (zfNat (μ (i+1))) (a (i+1)) (e (i+1)) := by
  let Q := TreeIteration.poset V
  let Y := TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X)
  have hP : (TreeIteration.poset V).P ∈ V := Q.P_mem
  have hX := hD.set
  have hY : Y ∈ V := powersetIn_mem (prod_mem omega_mem hX)
  have hPX : TransitiveModel.powersetIn V X ∈ V := powersetIn_mem hX
  have hpV : p ∈ V := trans hP hp
  have hle := definable_le (TreeIteration.poset V)
  have hh := hD.definable_hit
  have hn := definable_narrow hc.mem
  have hl := definable_atLevel (V := V)
  obtain ⟨m₀, -, hm₀⟩ := exists_ready hc hg hF hD hDF 0 0
  obtain ⟨T₀, hT₀, hd₀⟩ := hD.decide_many (.refl hp) m₀
  let R i a b c d := ∃ m ∈ ZFSet.omega.{u}, ∃ E ∈ Y, b = ZFSet.pair m E ∧
    ∃ m' ∈ ZFSet.omega.{u}, ∃ E' ∈ Y, d = ZFSet.pair m' E' ∧ AtLevel i c a ∧ m ∈ m' ∧
      Ready V X D ρ p (insert i i) m' ∧ Blk V X D ρ m m' c E'
  obtain ⟨h, hh, hhf, a, b, ha0, hb0, hab, hstep⟩ := partial_sequence (V := V) (R := R)
    hP (prod_mem omega_mem hY) hT₀.mem_left (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m₀,
      (mem_powersetIn (prod_mem omega_mem hX)).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩⟩)
    (by unfold R Ready Blk; zfdef [hle, hh, hn, hl])
  let I (i : ℕ) := Q.Le (a i) p ∧ ∃ m : ℕ, ∃ E ∈ Y, b i = ZFSet.pair (zfNat m) E ∧
    Ready V X D ρ p (zfNat i) (zfNat m)
  have hnext (i : ℕ) (hi : I i) : R (zfNat i) (a i) (b i) (a (i+1)) (b (i+1)) := by
    obtain ⟨hap, m, E, hE, hb, hr⟩ := hi
    obtain ⟨m', hmm, hr'⟩ := exists_ready hc hg hF hD hDF (i+1) m
    obtain ⟨S, hS, hSa, E', hE', hB⟩ := hr _ hap.mem_left hap _ (zfNat_mem_omega m')
    exact hstep i ⟨S, hS, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m', hE'⟩, _,
      zfNat_mem_omega m, E, hE, hb, _, zfNat_mem_omega m', E', hE', rfl, hSa,
      mem_zfNat_nat_iff.mpr ⟨m, hmm, rfl⟩, hr', hB⟩
  have hmem (i : ℕ) : a i ∈ Q.P := by
    have := apply_mem_codomain hhf (zfNat_mem_omega i)
    rw [hab] at this
    exact (ZFSet.pair_mem_prod.mp this).1
  have hI (i : ℕ) : I i := by
    induction i with
    | zero =>
      refine ⟨ha0 ▸ hT₀, m₀, ∅, ?_, hb0, hm₀⟩
      exact (mem_powersetIn (prod_mem omega_mem hX)).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
    | succ i ih =>
      obtain ⟨m, -, E, -, -, m', hm', E', hE', hb', hl, -, hr, -⟩ := hnext i ih
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hm'
      exact ⟨(TreeIteration.le ((atLevel_iff (hmem _) (hmem _)).mp hl)).trans ih.1, m', E', hE',
        hb', hr⟩
  choose hap μ e heY hbe hr using hI
  refine ⟨h, a, e, μ, hh, hhf, fun i ↦ (hab i).trans (by rw [hbe]), hap 0, fun n hn ↦ ?_,
    fun i ↦ ?_⟩
  · have h' := (hbe 0).symm.trans hb0
    obtain ⟨h₁, -⟩ := ZFSet.pair_inj.mp h'
    rw [zfNat_injective h₁] at hn
    rw [ha0]
    exact hd₀ n hn
  · obtain ⟨m, -, E, -, hb, m', -, E', -, hb', hl, hmm, -, hB⟩ :=
      hnext i ⟨hap i, μ i, e i, heY i, hbe i, hr i⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hbe i).symm.trans hb)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hbe (i+1)).symm.trans hb')
    obtain ⟨k, hk, he⟩ := mem_zfNat_nat_iff.mp hmm
    exact ⟨(atLevel_iff (hmem _) (hmem _)).mp hl, zfNat_injective he ▸ hk, hB⟩

/-- **Tree posets have the Laver property.** -/
theorem hasLaverProperty_poset : HasLaverProperty (TreeIteration.poset V) := by
  refine .of_hit fun c ρ hc hg h1 X p D F hFV hF hD hDF hp ↦ ?_
  let Q := TreeIteration.poset V
  let Y := TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega X)
  have hP : (TreeIteration.poset V).P ∈ V := Q.P_mem
  have hX := hD.set
  have hDm := hD.mem
  have hY : Y ∈ V := powersetIn_mem (prod_mem omega_mem hX)
  obtain ⟨h, a, e, μ, hh, hhf, hab, ha0, hd0, hstep⟩ := exists_blocks hc hg hF hD hDF hp
  have hμ : StrictMono μ := strictMono_nat_of_lt_succ fun i ↦ (hstep i).2.1
  have hmem (i : ℕ) : a i ∈ Q.P ∧ e i ∈ Y := by
    have := apply_mem_codomain hhf (zfNat_mem_omega i)
    rw [hab] at this
    have := ZFSet.pair_mem_prod.mp this
    exact ⟨this.1, (ZFSet.pair_mem_prod.mp this.2).2⟩
  have hent (i : ℕ) (z) : ZFSet.pair (zfNat i) z ∈ h ↔
      z = ZFSet.pair (a i) (ZFSet.pair (zfNat (μ i)) (e i)) := by
    have hf := isFunction_of_isFunc hhf
    constructor
    · intro hz
      exact (apply_eq_of_mem hf hz).symm.trans (hab i)
    · rintro rfl
      rw [← hab]
      exact pair_apply_mem hf ((dom_eq_of_isFunc hhf).symm ▸ zfNat_mem_omega i)
  -- the lower bound
  let s := ZFSet.pairSep (fun i t ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ E ∈ Y,
    ZFSet.pair i (ZFSet.pair t (ZFSet.pair m E)) ∈ h) ZFSet.omega Q.P
  have hs : s ∈ V := pairSep_mem (by zfdef) omega_mem hP
  have hsi (i : ℕ) (t) : ZFSet.pair (zfNat i) t ∈ s ↔ t = a i := by
    constructor
    · intro hz
      obtain ⟨_, -, _, -, heq, m, -, E, -, hz⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact (ZFSet.pair_inj.mp ((hent i _).mp hz)).1
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega i, _, (hmem i).1, rfl, _,
        zfNat_mem_omega _, _, (hmem i).2, (hent i _).mpr rfl⟩
  have hsf : ZFSet.IsFunc ZFSet.omega Q.P s := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨a i, (hsi i _).mpr rfl, fun t ht ↦ (hsi i t).mp ht⟩
  have hsa (i : ℕ) : apply s (zfNat i) = a i :=
    apply_eq_of_mem (isFunction_of_isFunc hsf) ((hsi i _).mpr rfl)
  obtain ⟨T, hT, hTa⟩ := TreeIteration.fusion hs hsf fun n hn ↦ by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    change TreeIteration.leAt V _ (apply s (zfNat (i+1))) _
    rw [hsa, hsa]
    exact (hstep i).1
  have hTa (i : ℕ) : Q.Le T (a i) := by
    have := TreeIteration.le (hTa _ (zfNat_mem_omega i))
    rwa [hsa] at this
  -- the slalom
  let R n x := (n ∈ zfNat.{u} (μ 0) ∧ ZFSet.pair (a 0) (ZFSet.pair n x) ∈ D) ∨
    ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ Q.P, ∃ m ∈ ZFSet.omega.{u}, ∃ E ∈ Y,
      ZFSet.pair i (ZFSet.pair t (ZFSet.pair m E)) ∈ h ∧ ∃ t' ∈ Q.P, ∃ m' ∈ ZFSet.omega.{u},
        ∃ E' ∈ Y, ZFSet.pair (insert i i) (ZFSet.pair t' (ZFSet.pair m' E')) ∈ h ∧
          n ∈ m' ∧ n ∉ m ∧ ZFSet.pair n x ∈ E'
  let S := ZFSet.pairSep R ZFSet.omega X
  have ha0V : a 0 ∈ V := trans hP (hmem 0).1
  have hμV : zfNat.{u} (μ 0) ∈ V := trans omega_mem (zfNat_mem_omega _)
  have hS : S ∈ V := pairSep_mem (by unfold R; zfdef) omega_mem hX
  have hSi {n : ℕ} {x} : ZFSet.pair (zfNat n) x ∈ S ↔ x ∈ X ∧
      ((n < μ 0 ∧ ZFSet.pair (a 0) (ZFSet.pair (zfNat n) x) ∈ D) ∨
        ∃ i, n < μ (i+1) ∧ μ i ≤ n ∧ ZFSet.pair (zfNat n) x ∈ e (i+1)) := by
    have hlt {n m : ℕ} : zfNat.{u} n ∈ zfNat m ↔ n < m := by
      refine ⟨fun h ↦ ?_, fun h ↦ mem_zfNat_nat_iff.mpr ⟨n, h, rfl⟩⟩
      obtain ⟨k, hk, he⟩ := mem_zfNat_nat_iff.mp h
      exact zfNat_injective he ▸ hk
    constructor
    · intro hz
      obtain ⟨_, -, _, hx, heq, hz⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      refine ⟨hx, hz.imp (fun hz ↦ ⟨hlt.mp hz.1, hz.2⟩) ?_⟩
      rintro ⟨i, hi, t, -, m, -, E, -, h₁, t', -, m', -, E', -, h₂, hn, hn', hE⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨-, h₁⟩ := ZFSet.pair_inj.mp ((hent i _).mp h₁)
      obtain ⟨-, h₂⟩ := ZFSet.pair_inj.mp ((hent (i+1) _).mp h₂)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
      exact ⟨i, hlt.mp hn, not_lt.mp fun h ↦ hn' (hlt.mpr h), hE⟩
    · rintro ⟨hx, hz⟩
      refine ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hx, rfl, hz.imp
        (fun hz ↦ ⟨hlt.mpr hz.1, hz.2⟩) ?_⟩
      rintro ⟨i, hn, hn', hE⟩
      exact ⟨_, zfNat_mem_omega i, _, (hmem i).1, _, zfNat_mem_omega _, _, (hmem i).2,
        (hent i _).mpr rfl, _, (hmem (i+1)).1, _, zfNat_mem_omega _, _, (hmem (i+1)).2,
        (hent (i+1) _).mpr rfl, hlt.mpr hn, fun h ↦ (not_lt.mpr hn') (hlt.mp h), hE⟩
  have hblock (i n : ℕ) (h₁ : μ i ≤ n) (h₂ : n < μ (i+1)) := (hstep i).2.2 (zfNat n)
    (mem_zfNat_nat_iff.mpr ⟨n, h₂, rfl⟩) fun h ↦ by
      obtain ⟨k, hk, he⟩ := mem_zfNat_nat_iff.mp h
      have := zfNat_injective he
      omega
  refine ⟨T, (hTa 0).trans ha0, S, ⟨hS, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun n hn ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · by_cases hn : n < μ 0
    · have : (slice S n).Subsingleton := fun x hx y hy ↦ by
        have key {x} (hx : x ∈ slice S n) : ZFSet.pair (a 0) (ZFSet.pair (zfNat n) x) ∈ D := by
          rcases (hSi.mp hx).2 with h | ⟨i, -, h, -⟩
          · exact h.2
          · have := hμ.monotone (Nat.zero_le i)
            omega
        exact hD.uniq _ _ _ _ (key hx) (key hy)
      exact (Set.encard_le_one_iff_subsingleton.mpr this).trans (by exact_mod_cast h1 n)
    · by_cases hi : ∃ i, n < μ (i+1) ∧ μ i ≤ n
      · obtain ⟨i, h₂, h₁⟩ := hi
        obtain ⟨⟨y, hy, hyn, hyE⟩, -⟩ := hblock i n h₁ h₂
        refine (Set.encard_le_encard (t := {x | x ∈ y}) fun x hx ↦ ?_).trans
          ((narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mp hyn)
        obtain ⟨hxX, h | ⟨j, hj₂, hj₁, hE⟩⟩ := hSi.mp hx
        · exact (hn h.1).elim
        · obtain rfl : j = i := by
            rcases lt_trichotomy j i with h | h | h
            · have : μ (j+1) ≤ μ i := hμ.monotone (Nat.succ_le_iff.mpr h)
              omega
            · exact h
            · have : μ (i+1) ≤ μ j := hμ.monotone (Nat.succ_le_iff.mpr h)
              omega
          exact hyE x hxX hE
      · have : slice S n = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ by
          rcases (hSi.mp hx).2 with h | ⟨i, h₂, h₁, -⟩
          · exact hn h.1
          · exact hi ⟨i, h₂, h₁⟩
        rw [this, Set.encard_empty]
        exact zero_le
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    by_cases hn : n < μ 0
    · obtain ⟨x, hx⟩ := hd0 n hn
      intro s hs
      exact ⟨s, .refl hs.mem_left, x, hD.down _ _ _ _ hx (hs.trans (hTa 0)),
        hSi.mpr ⟨(hD.sub _ _ _ hx).2.2, .inl ⟨hn, hx⟩⟩⟩
    · obtain ⟨i, h₂, h₁⟩ : ∃ i, n < μ (i+1) ∧ μ i ≤ n := by
        have hex : ∃ i, n < μ i := ⟨n+1, Nat.lt_of_succ_le (hμ.le_apply)⟩
        classical
        obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero (n := Nat.find hex) fun h ↦
          hn (h ▸ Nat.find_spec hex)
        exact ⟨i, by simpa [hi] using Nat.find_spec hex,
          not_lt.mp (Nat.find_min hex (hi ▸ Nat.lt_succ_self i))⟩
      obtain ⟨-, hhit⟩ := hblock i n h₁ h₂
      refine (hhit.below (hTa (i+1))).enlarge fun x hx ↦ ?_
      have hE := ((mem_powersetIn (prod_mem omega_mem hX)).mp (hmem (i+1)).2).2
      exact hSi.mpr ⟨(ZFSet.pair_mem_prod.mp (hE hx)).2, .inr ⟨i, h₂, h₁, hx⟩⟩

end Tree

end TopologyByExample.Forcing.ProperPreservation
