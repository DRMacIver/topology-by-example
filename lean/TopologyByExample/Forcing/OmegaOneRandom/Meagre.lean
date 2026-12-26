/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.FiniteSupportAlpha.NullUniformity
public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.OmegaOneRandom.Evaluation
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import TopologyByExample.Forcing.ProperPreservation.Decided
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.RandomExtension.Bounding
import TopologyByExample.Forcing.RandomExtension.Splitting
import all TopologyByExample.Forcing.ColumnModels.RandomValues
import all TopologyByExample.Forcing.PartitionTight.Strings
import all TopologyByExample.Forcing.RandomExtension.PartitionGeneric
import all TopologyByExample.Forcing.RandomExtension.PartitionReading
import all TopologyByExample.Forcing.RandomSouslin.Random
import all TopologyByExample.Forcing.Universe.Borel
import all TopologyByExample.Forcing.OmegaOneRandom.SmallFamily
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Cardinal invariants after adding at most `ℵ₁` random reals

Let `κ` be a set of cardinality at most `ℵ₁` in a countable transitive model `M`. If the uniformity
number of the ideal of meagre sets is `ℵ₁` in `M`, then it is still `ℵ₁` after adding random reals
with coordinates in `κ`. For each set of natural numbers in the extension is read continuously from
countably many coordinates, and `ℵ₁` countable sets of coordinates suffice for this.

After adding `ℵ₁` random reals, the uniformity number of the ideal of null sets, the covering
number of the ideal of meagre sets, the splitting number and the tower number are `ℵ₁`. The bounding
number and the dominating number do not change. So the values are determined if the uniformity
number of the ideal of meagre sets is `ℵ₁` in `M`, or if the bounding number is larger than `ℵ₁`
in `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OmegaOneRandom

open TransitiveModel RandomPartition RandomColumns CreatureQSet Encodable
open PartitionTight hiding bit

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)

/-! ### Generic filters are given by points -/

private theorem bit_eq (b : Bool) : RandomColumns.bit.{u} b = PartitionTight.bit b := by
  cases b
  · exact rfl
  · exact rfl

private theorem word_eq (y : ℕ → Bool) (n : ℕ) : word.{u} y n = toSet (seg y n) := by
  obtain ⟨t, ht⟩ := exists_toSet (word_mem.{u} y n)
  rw [← ht]
  congr 1
  have key (i : ℕ) (b : Bool) : t[i]? = some b ↔ i < n ∧ b = y i := by
    rw [← pair_mem_toSet.{u}, ht, pair_mem_word]
    constructor
    · rintro ⟨k, hk, h1, h2⟩
      obtain rfl := zfNat_injective h1
      rw [← bit_eq] at h2
      exact ⟨hk, bit_injective h2⟩
    · rintro ⟨h1, rfl⟩
      exact ⟨i, h1, rfl, (bit_eq _).symm⟩
  refine List.ext_getElem? fun i ↦ ?_
  by_cases hi : i < n
  · rw [(key i (y i)).mpr ⟨hi, rfl⟩]
    simp [seg, hi]
  · rw [List.getElem?_eq_none (l := seg y n) (by simpa using hi)]
    refine Option.eq_none_iff_forall_ne_some.mpr fun b hb ↦ hi ((key i b).mp hb).1

/-- Every generic filter for adding random reals consists of the conditions which contain a certain
sequence of coin tosses. -/
theorem exists_eq_pointFilter {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) : ∃ x, G = pointFilter M hκ hω x := by
  classical
  obtain ⟨g, hgN, hg⟩ := exists_genericFun M hκ hω hG
  let x (ξ : ZFSet.{u}) : Bool := decide (ZFSet.pair ξ (zfNat 1) ∈ g)
  have hgx : graph x κ = g := by
    have hf := isFunction_of_isFunc hg.1
    have key {ξ c : ZFSet.{u}} (h : ZFSet.pair ξ c ∈ g) : c = RandomColumns.bit (x ξ) := by
      rcases eq_zero_or_one_of_mem_two (ZFSet.pair_mem_prod.mp (hg.1.1 h)).2 with rfl | rfl
      · have h1 : ZFSet.pair ξ (zfNat 1) ∉ g := fun h' ↦ zfNat_zero_ne_zfNat_one (hf.2 _ _ _ h h')
        simp [x, h1, RandomColumns.bit]
      · simp [x, h, RandomColumns.bit]
    ext z
    constructor
    · intro hz
      obtain ⟨ξ, hξ, c, -, rfl⟩ := ZFSet.mem_prod.mp ((graph_isFunc x κ).1 hz)
      obtain ⟨c', hc', -⟩ := hg.1.2 ξ hξ
      rwa [(pair_mem_graph.mp hz).2, ← key hc']
    · intro hz
      obtain ⟨ξ, hξ, c, -, rfl⟩ := ZFSet.mem_prod.mp (hg.1.1 hz)
      exact pair_mem_graph.mpr ⟨hξ, key hz⟩
  refine ⟨x, Set.ext fun p ↦ ?_⟩
  by_cases hp : p ∈ (randomPoset M.carrier κ hκ hω).P
  · obtain ⟨e, T, rfl⟩ := exists_eq_cond hκ hω hp
    obtain ⟨heM, hei, -, -, hT, -⟩ := (cond_iff hκ hω).mp hp
    have hs : M.carrier ⊆ (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier :=
      subset_genericExtension _ hG.one_mem
    obtain ⟨y, hy⟩ := exists_along hgN (hs heM) hg.1 hei.1
    have hw (l : ℕ) : word (along x e) l = str y l :=
      hy.eq_str hg.1 hei.1 (word_mem _ _) (hgx ▸ follows_word hei x l) (dom_word _ l)
    have h1 : ZFSet.pair e T ∈ pointFilter M hκ hω x ↔ ∀ n, str y n ∈ T := by
      have h2 : x ∈ randomSet (ZFSet.pair e T) ↔ ∀ n, word (along x e) n ∈ T := by
        rw [randomSet_pair]
        exact Iff.rfl
      simp only [hw] at h2
      exact (and_iff_right hp).trans h2
    rw [h1]
    exact ⟨fun h n ↦ str_mem_of_generic M hκ hω hG hg h hy n,
      mem_of_branch M hκ hω hG hg hgN hp hy⟩
  · exact iff_of_false (fun h ↦ hp (hG.subset h)) fun h ↦ hp h.1

/-! ### Reading from few points -/

section Reading

variable {x : ZFSet.{u} → Bool}
  (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x))

/-- A level code is read along a function of the ground model. -/
private theorem exists_reading {c : ZFSet.{u}} (hc : c ∈ M.carrier) (hcl : IsLevelCode c)
    {j : ℕ → ℕ} (hj : gr j ∈ reals M.carrier) {z : ℕ → Bool} {Y : Set ℕ}
    (hz : ∀ i, z i = true ↔ j i ∈ Y) :
    ∃ P Q, Reading (reals M.carrier) P Q ∧ Reads P Q Y (RandomColumns.value c z) := by
  classical
  have h𝒱 := arithClosed_reals (V := M.carrier)
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := M.carrier) (f := Nat.pair) Primrec₂.natPair
  obtain ⟨K, hK, hKs⟩ := PartitionTight.exists_coding (W := M.carrier)
  let D (n : ℕ) (t : Str) : Prop := ZFSet.pair (zfNat n) (toSet t) ∈ c
  have hD : Ar (reals M.carrier) fun p : ℕ × Str ↦ D p.1 p.2 := by
    have h1 : {k : ℕ | ∃ t : Str, encode t = k.unpair.2 ∧ D k.unpair.1 t} ∈ reals M.carrier := by
      refine mem_reals (P := fun k ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair i j) k ∈ φ ∧ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair t j ∈ K ∧
          ZFSet.pair i t ∈ c) (by zfdef) fun k ↦ ?_
      simp only [exists_mem_omega, hp, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨i, j, rfl, _, ht, htj, htc⟩
        obtain ⟨t, rfl⟩ := exists_toSet ht
        exact ⟨t, by simpa using (hKs t j).mp htj, by simpa [D] using htc⟩
      · rintro ⟨t, ht, htc⟩
        exact ⟨_, _, (Nat.pair_unpair k).symm, _, toSet_mem t, (hKs t _).mpr ht, htc⟩
    refine ((MeasuredQSet.ar_mem h1).comp h𝒱 (f := fun p : ℕ × Str ↦ Nat.pair p.1 (encode p.2))
      (by arith h𝒱 [Primrec₂.natPair])).of_iff fun p ↦ by simp
  have hlen (n : ℕ) : ∃ d, ∀ t : Str, D n t → t.length = d := by
    obtain ⟨d, hd, h⟩ := hcl.2 _ (zfNat_mem_omega n)
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    refine ⟨d, fun t ht ↦ ?_⟩
    have h1 := h _ (toSet_mem t) ht
    rw [dom_eq_of_isFunc (isFunc_toSet t)] at h1
    exact zfNat_injective h1
  obtain ⟨B, hB', hBD⟩ : ∃ B : ℕ × Str → Prop, Ar (reals M.carrier) B ∧ ∀ n t, D n t ↔ B (n, t) :=
    ⟨_, hD, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨A, hA, hA'⟩ : ∃ A : ℕ × ℕ → Prop, Ar (reals M.carrier) A ∧ ∀ i v, j i = v ↔ A (i, v) :=
    ⟨_, (ar_gr h𝒱).mpr hj, fun _ _ ↦ Iff.rfl⟩
  -- The string `t` agrees with the bits along `j`.
  let F (t ρ : Str) : Prop := ∀ (i : ℕ) (b : Bool), t[i]? = some b →
    ∃ v : ℕ, j i = v ∧ ρ[v]? = some b
  have hF : Ar (reals M.carrier) fun p : Str × Str ↦ F p.1 p.2 := by
    simp only [F, hA']
    arith h𝒱 [hA]
  obtain ⟨E, hE, hE'⟩ : ∃ E : Str × Str → Prop, Ar (reals M.carrier) E ∧ ∀ t ρ, F t ρ ↔ E (t, ρ) :=
    ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
  have hFm {t ρ ρ' : Str} (h : ρ <+: ρ') (hF : F t ρ) : F t ρ' := fun i b hb ↦ by
    obtain ⟨v, hv, h'⟩ := hF i b hb
    obtain ⟨r, rfl⟩ := h
    exact ⟨v, hv, by rwa [List.getElem?_append_left (List.getElem?_eq_some_iff.mp h').1]⟩
  have hFz {t : Str} {L : ℕ} (hF : F t (seg (pt Y) L)) : t = seg z t.length := by
    refine List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
    obtain ⟨_, rfl, h'⟩ := hF i _ (List.getElem?_eq_getElem h1)
    obtain ⟨_, h3⟩ := List.getElem?_eq_some_iff.mp h'
    rw [← h3]
    simp only [seg, List.getElem_map, List.getElem_range]
    exact Bool.eq_iff_iff.mpr (pt_eq_true.trans (hz i).symm)
  have hval (n : ℕ) : n ∈ RandomColumns.value c z ↔ ∃ l, D n (seg z l) := by
    simp only [RandomColumns.value, word_eq, Set.mem_ofPred_eq, D]
  refine ⟨fun m ρ ↦ ∃ t : Str, D m t ∧ F t ρ, fun m ρ ↦ (∀ t : Str, ¬ D m t) ∨
    ∃ t t' : Str, ¬ D m t ∧ D m t' ∧ t.length = t'.length ∧ F t ρ, ⟨?_, ?_, ?_, ?_, fun m ↦ ?_⟩,
      ⟨?_, ?_⟩⟩
  · simp only [hBD, hE']
    arith h𝒱 [hB', hE]
  · simp only [hBD, hE']
    arith h𝒱 [hB', hE]
  · exact fun m ρ ρ' h ⟨t, ht, hF⟩ ↦ ⟨t, ht, hFm h hF⟩
  · exact fun m ρ ρ' h h' ↦ h'.imp_right
      fun ⟨t, t', h1, h2, h3, hF⟩ ↦ ⟨t, t', h1, h2, h3, hFm h hF⟩
  · by_cases hm : ∃ t', D m t'
    · obtain ⟨t', ht'⟩ := hm
      refine ⟨(Finset.range t'.length).sup j + 1, fun ρ hρ ↦ ?_⟩
      let t := seg (fun i ↦ ρ.getD (j i) false) t'.length
      have hF : F t ρ := fun i b hb ↦ by
        obtain ⟨hi, hb⟩ := List.getElem?_eq_some_iff.mp hb
        have hi' : i < t'.length := by simpa [t] using hi
        have h1 : j i < ρ.length := (Nat.lt_succ_of_le
          (Finset.le_sup (Finset.mem_range.mpr hi'))).trans_le hρ
        refine ⟨_, rfl, ?_⟩
        rw [← hb, List.getElem?_eq_getElem h1]
        simp [t, seg, h1]
      by_cases ht : D m t
      · exact .inl ⟨t, ht, hF⟩
      · exact .inr (.inr ⟨t, t', ht, ht', by simp [t], hF⟩)
    · exact ⟨0, fun _ _ ↦ .inr (.inl fun t ht ↦ hm ⟨t, ht⟩)⟩
  · rintro m L ⟨t, ht, hF⟩
    exact (hval m).mpr ⟨t.length, hFz hF ▸ ht⟩
  · rintro m L h hm
    obtain ⟨l, hl⟩ := (hval m).mp hm
    rcases h with h | ⟨t, t', h1, h2, h3, hF⟩
    · exact h _ hl
    · obtain ⟨d, hd⟩ := hlen m
      have h4 : t.length = l := by simpa [h3, hd _ h2] using (hd _ hl).symm
      refine h1 ?_
      rw [hFz hF, h4]
      exact hl

/-- **Few points suffice.** If the set of coordinates has cardinality at most `ℵ₁`, then each set of
natural numbers in the extension is read from a member of a small family. -/
private theorem exists_family (hκ1 : HasInjectionIn M.carrier κ (aleph1In M.carrier)) :
    ∃ ℛ : Set (Set ℕ), SmallIn (model M hκ hω hx).carrier ℛ ∧
      ∀ D ∈ reals (model M hκ hω hx).carrier,
        ∃ Y ∈ ℛ, ∃ P Q, Reading (reals M.carrier) P Q ∧ Reads P Q Y D := by
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP := powersetIn_mem (prod_mem h1M hW)
  let N := (model M hκ hω hx).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension _ hx.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ (randomPoset_hasCCC hκ hω) hx
  obtain ⟨r, hr, hri⟩ := hκ1
  -- An injection into `ω` for each countable ordinal.
  obtain ⟨J, hJ, hJf, hJi⟩ := exists_selector_of_definable h1M hP
    (P := fun α I ↦ IsInjection α ZFSet.omega I)
    (((PureDelta0.isInjection 0 2 1).toDefinable2 (M := M.carrier) [ZFSet.omega]
      (by simp [hW])).of_iff fun _ _ ↦ Iff.rfl)
    fun α hα ↦ by
      obtain ⟨I, hI, hIi⟩ := isCountableIn_of_mem_aleph1In hα
      refine ⟨I, (mem_powersetIn (prod_mem h1M hW)).mpr ⟨hI, fun z hz ↦ ?_⟩, hIi⟩
      obtain ⟨ζ, hζ, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hIi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hα hζ, hn⟩
  let g := graph x κ
  have hg : g ∈ N := graph_mem M hκ hω hx
  have hPN := hs hP
  have hJN := hs hJ
  have hrN := hs hr
  have hκN := hs hκ
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  have hbN : RandomColumns.bit.{u} true ∈ N := trans omega_mem (zfNat_mem_omega 1)
  let R (y α : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, (n ∈ y ↔
    ∃ I ∈ powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega), ZFSet.pair α I ∈ J ∧
      ∃ ζ ∈ α, ZFSet.pair ζ n ∈ I ∧ ∃ ξ ∈ κ, ZFSet.pair ξ ζ ∈ r ∧
        ZFSet.pair ξ (RandomColumns.bit true) ∈ g)
  have hR : Definable2 N R := by unfold R; zfdef
  let T (α : ZFSet.{u}) : Set ℕ := {n | ∃ ζ ∈ α, ZFSet.pair ζ (zfNat n) ∈ apply J α ∧ ∃ ξ ∈ κ,
    ZFSet.pair ξ ζ ∈ r ∧ ZFSet.pair ξ (RandomColumns.bit true) ∈ g}
  have hJfun := isFunction_of_isFunc hJf
  have hRT {α : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) (n : ℕ) :
      (∃ I ∈ powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega),
        ZFSet.pair α I ∈ J ∧ ∃ ζ ∈ α, ZFSet.pair ζ (zfNat n) ∈ I ∧ ∃ ξ ∈ κ, ZFSet.pair ξ ζ ∈ r ∧
          ZFSet.pair ξ (RandomColumns.bit true) ∈ g) ↔ n ∈ T α := by
    constructor
    · rintro ⟨I, -, hI, h⟩
      change ∃ ζ ∈ α, ZFSet.pair ζ (zfNat n) ∈ apply J α ∧ _
      rwa [apply_eq_of_mem hJfun hI]
    · exact fun h ↦ ⟨_, apply_mem_codomain hJf hα,
        pair_apply_mem hJfun ((dom_eq_of_isFunc hJf).symm ▸ hα), h⟩
  have hT {α : ZFSet.{u}} (hα : α ∈ aleph1In M.carrier) : T α ∈ reals N := by
    have hαN : α ∈ N := hs (trans h1M hα)
    exact mem_reals (P := fun n ↦
      ∃ I ∈ powersetIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega),
        ZFSet.pair α I ∈ J ∧ ∃ ζ ∈ α, ZFSet.pair ζ n ∈ I ∧ ∃ ξ ∈ κ, ZFSet.pair ξ ζ ∈ r ∧
          ZFSet.pair ξ (RandomColumns.bit true) ∈ g) (by zfdef) (hRT hα)
  have h1N' : aleph1In M.carrier ∈ N := hs h1M
  let E := ZFSet.sep (fun y ↦ ∃ α ∈ aleph1In M.carrier, R y α) (powersetIn N ZFSet.omega)
  have hE : E ∈ N := sep_mem_of_definable (by zfdef [hR]) (powersetIn_mem hωN)
  refine ⟨{S | natSet S ∈ E}, ⟨E, hE, ?_, ZFSet.sep_subset, fun _ ↦ Iff.rfl⟩, fun D hD ↦ ?_⟩
  · rw [h1N]
    refine ProperPreservation.hasInjectionIn_of_determined hE h1N' hR
      (fun y hy ↦ (ZFSet.mem_sep.mp hy).2) fun y hy y' hy' α hα h1 h2 ↦ ?_
    have hyω := ((mem_powersetIn hωN).mp (ZFSet.mem_sep.mp hy).1).2
    have hyω' := ((mem_powersetIn hωN).mp (ZFSet.mem_sep.mp hy').1).2
    ext n
    exact ⟨fun h ↦ (h2 n (hyω h)).mpr ((h1 n (hyω h)).mp h),
      fun h ↦ (h1 n (hyω' h)).mpr ((h2 n (hyω' h)).mp h)⟩
  obtain ⟨e, he, hei, c, hc, hcl, hcD⟩ := exists_value M hκ hω hx hD
  -- The coordinates along `e` are bounded.
  let S := ZFSet.sep (fun ζ ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ ξ ∈ κ, ZFSet.pair i ξ ∈ e ∧
    ZFSet.pair ξ ζ ∈ r) (aleph1In M.carrier)
  have hSM : S ∈ M.carrier := sep_mem_of_definable (by zfdef) h1M
  have hSi : IsCountableIn M.carrier S := by
    refine ProperPreservation.hasInjectionIn_of_determined hSM hW
      (R := fun ζ i ↦ ∃ ξ ∈ κ, ZFSet.pair i ξ ∈ e ∧ ZFSet.pair ξ ζ ∈ r) (by zfdef)
      (fun ζ hζ ↦ (ZFSet.mem_sep.mp hζ).2) fun ζ _ ζ' _ i _ ↦ ?_
    rintro ⟨ξ, -, h1, h2⟩ ⟨ξ', -, h1', h2'⟩
    obtain rfl := (isFunction_of_isFunc hei.1).2 _ _ _ h1 h1'
    exact (isFunction_of_isFunc hri.1).2 _ _ _ h2 h2'
  obtain ⟨α, hα, hSα⟩ := exists_bound_of_isCountableIn_aleph1 hSM ZFSet.sep_subset hSi
  have hαM := trans h1M hα
  have hI := hJi α hα
  have hIM : apply J α ∈ M.carrier := trans hP (apply_mem_codomain hJf hα)
  obtain ⟨j, hj, hjs⟩ := BorelIn.choose_fun (M := M.carrier) (P := fun i n ↦ ∃ ξ ∈ κ, ∃ ζ ∈ α,
      ZFSet.pair i ξ ∈ e ∧ ZFSet.pair ξ ζ ∈ r ∧ ZFSet.pair ζ n ∈ apply J α) (by zfdef) fun i ↦ by
    obtain ⟨ξ, hξ, -⟩ := hei.1.2 _ (zfNat_mem_omega i)
    have hξκ := (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
    obtain ⟨ζ, hζ, -⟩ := hri.1.2 ξ hξκ
    have hζα := hSα ζ (ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hri.1.1 hζ)).2, _,
      zfNat_mem_omega i, ξ, hξκ, hξ, hζ⟩)
    obtain ⟨n, hn, -⟩ := hI.1.2 ζ hζα
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hI.1.1 hn)).2
    exact ⟨n, ξ, hξκ, ζ, hζα, hξ, hζ, hn⟩
  have hz (i : ℕ) : along x e i = true ↔ j i ∈ T α := by
    obtain ⟨ξ, hξ, ζ, hζ, h1, h2, h3⟩ := hjs i
    have h4 : ZFSet.pair ξ (RandomColumns.bit true) ∈ g ↔ along x e i = true := by
      rw [along, apply_eq_of_mem (isFunction_of_isFunc hei.1) h1]
      exact pair_mem_graph.trans ((and_iff_right hξ).trans (bit_injective.eq_iff.trans eq_comm))
    rw [← h4]
    constructor
    · exact fun h ↦ ⟨ζ, hζ, h3, ξ, hξ, h2, h⟩
    · rintro ⟨ζ', hζ', h3', ξ', hξ', h2', h⟩
      obtain rfl := hI.2 ζ hζ ζ' hζ' _ (zfNat_mem_omega _) h3 h3'
      obtain rfl := hri.2 ξ hξ ξ' hξ' ζ (isOrdinal_aleph1In.isTransitive _ hα hζ) h2 h2'
      exact h
  obtain ⟨P, Q, hPQ, hr⟩ := exists_reading M hc hcl (code_mem.mp hj) hz
  have hDv : D = RandomColumns.value c (along x e) := by
    ext n
    rw [← hcD, zfNat_mem_natSet]
  refine ⟨T α, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωN).mpr ⟨hT hα, natSet_subset _⟩, α, hα,
    fun n hn ↦ ?_⟩, P, Q, hPQ, hDv ▸ hr⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact zfNat_mem_natSet.trans (hRT hα n).symm

end Reading

/-! ### The invariants -/

variable {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G)

/-- **The uniformity number of the ideal of meagre sets** remains `ℵ₁` if at most `ℵ₁` random reals
are added. -/
theorem _root_.TopologyByExample.Forcing.randomPoset_meagreUniformityEqAleph1In
    (hκ1 : HasInjectionIn M.carrier κ (aleph1In M.carrier))
    (h : MeagreUniformityEqAleph1In M.carrier) :
    MeagreUniformityEqAleph1In (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := by
  obtain ⟨x, rfl⟩ := exists_eq_pointFilter M hκ hω hG
  obtain ⟨ℛ, hℛ, hr⟩ := exists_family M hκ hω hG hκ1
  refine meagreUniformityEqAleph1In_of_reading (subset_genericExtension _ hG.one_mem)
    (ccc_aleph1In_eq M _ (randomPoset_hasCCC hκ hω) hG).symm hℛ (fun a ha ↦ ?_) hr h
  obtain ⟨b, hb, hab⟩ := bounds_of_eventually (randomPoset_omega_omega_bounding M hκ hω hG) a
    (code_mem.mpr ha)
  exact ⟨b, code_mem.mp hb, hab⟩

section Values

variable (h1 : aleph1In M.carrier ⊆ κ) (hκ1 : HasInjectionIn M.carrier κ (aleph1In M.carrier))

include h1 hκ1

/-- After adding `ℵ₁` random reals there is a Sierpiński set. -/
theorem existsSierpinskiSetIn :
    ExistsSierpinskiSetIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := by
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 := prod_mem h1M h1M
  refine randomPoset_existsSierpinskiSetIn M hκ hω h1 ?_ hG
  exact hasInjectionIn_trans (prod_mem hκ hW) h2 hκ
    (hasInjectionIn_prod_map hκ hW h1M h1M hκ1
      (hasInjectionIn_of_subset hW omega_subset_aleph1In))
    (hasInjectionIn_trans h2 h1M hκ
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
      (hasInjectionIn_of_subset h1M h1))

/-- **Values which do not depend on the ground model.** After adding `ℵ₁` random reals, the
uniformity number of the ideal of null sets, the covering number of the ideal of meagre sets, the
splitting number and the tower number are `ℵ₁`. -/
theorem small_values :
    NullUniformityEqAleph1In (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier ∧
      MeagreCoveringEqAleph1In (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier ∧
      TowerNumberEqAleph1In (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier := by
  have hS := existsSierpinskiSetIn M hκ hω hG h1 hκ1
  have hs := existsSierpinskiSetIn_implies_splittingNumberEqAleph1In hS
  exact ⟨hS.nullUniformityEqAleph1In, existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS, hs,
    splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs⟩

/-- **Values for `𝔟 > ℵ₁`.** If the bounding number is larger than `ℵ₁` in the ground model and
Borel's conjecture fails there, then after adding `ℵ₁` random reals the bounding number, the
dominating number and the uniformity number of the ideal of meagre sets are larger than `ℵ₁`, and
the splitting number and the covering number are `ℵ₁`. -/
theorem invariantValues_of_not_bounding (hb : ¬ BoundingNumberEqAleph1In M.carrier)
    (hB : ¬ BorelIn M.carrier) :
    InvariantValues (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier
      true true true false true false false := by
  obtain ⟨-, hc, hs, -⟩ := small_values M hκ hω hG h1 hκ1
  have hbN := mt (randomPoset_boundingNumberEqAleph1In_iff M hκ hω hG).mp hb
  exact .of_large (iff_of_true rfl hs) (iff_of_true rfl hbN)
    (iff_of_false Bool.false_ne_true (not_not_intro hc))
    (iff_of_true rfl (mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hbN))
    (mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hbN)
    (randomPoset_not_borelIn M hκ hω hG hB)

/-- **Values for `non(ℳ) = ℵ₁ < 𝔡`.** If the uniformity number of the ideal of meagre sets is `ℵ₁`
and the dominating number is larger than `ℵ₁` in the ground model, then this is still true after
adding `ℵ₁` random reals, and the splitting number, the bounding number and the covering number are
`ℵ₁`. -/
theorem invariantValues_of_uniformity (hn : MeagreUniformityEqAleph1In M.carrier)
    (hd : ¬ DominatingNumberEqAleph1In M.carrier) :
    InvariantValues (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier
      true false true false false false false := by
  obtain ⟨-, hc, hs, -⟩ := small_values M hκ hω hG h1 hκ1
  have hnN := randomPoset_meagreUniformityEqAleph1In M hκ hω hG hκ1 hn
  have hbN := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hnN
  have hf := Bool.false_ne_true
  exact .of_large (iff_of_true rfl hs) (iff_of_false hf (not_not_intro hbN))
    (iff_of_false hf (not_not_intro hc)) (iff_of_false hf (not_not_intro hnN))
    (mt (randomPoset_dominatingNumberEqAleph1In_iff M hκ hω hG).mp hd)
    (not_borelIn_of_boundingNumberEqAleph1In hbN)

end Values

/-- **Values for `𝔡 = non(ℳ) = ℵ₁`.** If the dominating number and the uniformity number of the
ideal of meagre sets are `ℵ₁` in the ground model, then after adding at most `ℵ₁` random reals only
the partition of the Cantor space into closed sets remains to be decided. -/
theorem invariantValues_of_dominating (hκ1 : HasInjectionIn M.carrier κ (aleph1In M.carrier))
    (hd : DominatingNumberEqAleph1In M.carrier) (hn : MeagreUniformityEqAleph1In M.carrier)
    {P : Bool}
    (hP : P ↔ ClosedPartitionIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier) :
    InvariantValues (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier
      true false false false false false P :=
  .of_dominating ((randomPoset_dominatingNumberEqAleph1In_iff M hκ hω hG).mpr hd)
    (iff_of_false Bool.false_ne_true (not_not_intro
      (randomPoset_meagreUniformityEqAleph1In M hκ hω hG hκ1 hn))) hP

/-- The poset for adding `ℵ₁` random reals satisfies the hypotheses on the set of coordinates. -/
theorem hasInjectionIn_aleph1_self :
    HasInjectionIn M.carrier (aleph1In M.carrier) (aleph1In M.carrier) :=
  hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h

assert_standard_axioms randomPoset_meagreUniformityEqAleph1In
assert_standard_axioms small_values
assert_standard_axioms invariantValues_of_not_bounding
assert_standard_axioms invariantValues_of_uniformity
assert_standard_axioms invariantValues_of_dominating

end TopologyByExample.Forcing.OmegaOneRandom
