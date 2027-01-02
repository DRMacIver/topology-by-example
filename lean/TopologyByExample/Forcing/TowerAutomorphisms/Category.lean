/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Choice
public import TopologyByExample.Forcing.IndependentSplitting.Quotient
public import TopologyByExample.Forcing.PartitionTight.Labels
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
public import TopologyByExample.Forcing.TowerAutomorphisms.Generic
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.MeasuredQSet.Arith
import TopologyByExample.Forcing.TowerAutomorphisms.Permutations

/-!
# The covering number and the uniformity of the meagre ideal after the tower

In the last model of the iteration of tower forcings `cov(ℳ)` and `non(ℳ)` are larger than `ℵ₁`. For
a family of `ℵ₁` sets of natural numbers, or of `ℵ₁` closed nowhere dense sets, belongs to an
earlier stage, so we can use the Cohen real and the meagre set given by two consecutive permutations
of the tower.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel IndependentSplitting PartitionTight Encodable

/-! ### Binary strings in the model -/

/-- The finite binary sequence given by a list. -/
@[expose] noncomputable def seq (l : List Bool) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i b, l[i]? = some b ∧ z = ZFSet.pair (zfNat i) (zfNat b.toNat))
    (ZFSet.prod ZFSet.omega ZFSet.omega)

theorem mem_seq {l : List Bool} {z : ZFSet.{u}} :
    z ∈ seq l ↔ ∃ i b, l[i]? = some b ∧ z = ZFSet.pair (zfNat i) (zfNat b.toNat) :=
  ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨i, _, _, h⟩ ↦
    h ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega _⟩)

theorem toNat_inj {b c : Bool} (h : zfNat.{u} b.toNat = zfNat c.toNat) : b = c :=
  by simpa using congrArg (· == 1) (zfNat_injective h)

theorem pair_mem_seq {l : List Bool} {i : ℕ} {b : Bool} :
    ZFSet.pair (zfNat.{u} i) (zfNat b.toNat) ∈ seq l ↔ l[i]? = some b := by
  refine mem_seq.trans ⟨fun ⟨i', b', h, he⟩ ↦ ?_, fun h ↦ ⟨i, b, h, rfl⟩⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  rwa [zfNat_injective h1, toNat_inj h2]

private theorem toNat_mem_two (b : Bool) : zfNat.{u} b.toNat ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (by cases b <;> simp)

private theorem exists_bool {y : ZFSet.{u}} (h : y ∈ zfNat.{u} 2) :
    ∃ b : Bool, y = zfNat b.toNat := by
  obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp h
  obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
  exacts [⟨false, rfl⟩, ⟨true, rfl⟩]

theorem seq_mem (l : List Bool) : seq l ∈ rndBinSeqs.{u} := by
  refine mem_finSeqs.mpr ⟨zfNat l.length, zfNat_mem_omega _, fun z hz ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨i, b, h, rfl⟩ := mem_seq.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (List.getElem?_eq_some_iff.mp h).1,
      toNat_mem_two b⟩
  · obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hx
    refine ⟨zfNat (l[i]).toNat, pair_mem_seq.mpr (List.getElem?_eq_getElem hi), fun y hy ↦ ?_⟩
    obtain ⟨i', b, h, he⟩ := mem_seq.mp hy
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    rw [← zfNat_injective h1, List.getElem?_eq_getElem hi] at h
    rw [Option.some.inj h]

theorem exists_seq_eq {s : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) : ∃ l, seq l = s := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have (i : Fin n) : ∃ b : Bool, ZFSet.pair (zfNat i) (zfNat b.toNat) ∈ s := by
    obtain ⟨y, hy, -⟩ := hf.2 _ (zfNat_mem_iff.mpr i.isLt)
    obtain ⟨b, rfl⟩ := exists_bool (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
    exact ⟨b, hy⟩
  choose c hc using this
  refine ⟨List.ofFn c, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
  · obtain ⟨i, b, h, rfl⟩ := mem_seq.mp hz
    obtain ⟨hi, h⟩ := List.getElem?_eq_some_iff.mp h
    rw [List.getElem_ofFn] at h
    exact h ▸ hc _
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨i, hi, rfl⟩ := mem_zfNat_nat_iff.mp hx
    rw [(isFunction_of_isFunc hf).2 _ _ _ hz (hc ⟨i, hi⟩), pair_mem_seq]
    simp [hi]

theorem seq_subset {l l' : List Bool} : seq.{u} l ⊆ seq l' ↔ l <+: l' := by
  rw [List.prefix_iff_getElem?]
  refine ⟨fun h i hi ↦ pair_mem_seq.mp (h (pair_mem_seq.mpr (List.getElem?_eq_getElem hi))),
    fun h z hz ↦ ?_⟩
  obtain ⟨i, b, hb, rfl⟩ := mem_seq.mp hz
  obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp hb
  exact pair_mem_seq.mpr (h i hi)

/-- The point `x` of Cantor space is the characteristic function of `S`. -/
@[expose] def Char (x : ZFSet.{u}) (S : Set ℕ) : Prop :=
  ∀ (i : ℕ) (b : Bool), ZFSet.pair (zfNat i) (zfNat b.toNat) ∈ x ↔ (b = true ↔ i ∈ S)

variable {W : Set ZFSet.{u}} [TransitiveModel W]

theorem exists_set {x : ZFSet.{u}} (hx : x ∈ cantorRealsIn W) :
    ∃ S ∈ reals W, Char x S := by
  obtain ⟨hxW, hf⟩ := mem_cantorRealsIn.mp hx
  have h1 : zfNat.{u} 1 ∈ W := trans omega_mem (zfNat_mem_omega 1)
  refine ⟨{i | ZFSet.pair (zfNat i) (zfNat 1) ∈ x},
    mem_reals (P := fun z ↦ ZFSet.pair z (zfNat 1) ∈ x) (by zfdef) fun _ ↦ Iff.rfl, fun i b ↦ ?_⟩
  have hu {b c : Bool} (h : ZFSet.pair (zfNat i) (zfNat b.toNat) ∈ x)
      (h' : ZFSet.pair (zfNat i) (zfNat c.toNat) ∈ x) : b = c :=
    toNat_inj ((isFunction_of_isFunc hf).2 _ _ _ h h')
  obtain ⟨y, hy, -⟩ := hf.2 _ (zfNat_mem_omega i)
  obtain ⟨c, rfl⟩ := exists_bool (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
  have hb (b : Bool) : ZFSet.pair (zfNat i) (zfNat b.toNat) ∈ x ↔ b = c :=
    ⟨fun h ↦ hu h hy, fun h ↦ h ▸ hy⟩
  rw [hb]
  change _ ↔ (_ ↔ ZFSet.pair (zfNat i) (zfNat true.toNat) ∈ x)
  rw [hb]
  cases b <;> cases c <;> simp

private theorem exists_point {S : Set ℕ} (hS : S ∈ reals W) : ∃ x ∈ cantorRealsIn W, Char x S := by
  classical
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hn (n : ℕ) : zfNat.{u} n ∈ W := trans hω (zfNat_mem_omega n)
  have h1 := hn 1
  have h2 := hn 2
  have hS' : natSet.{u} S ∈ W := hS
  let x := ZFSet.pairSep (fun i b ↦ b = zfNat 1 ↔ i ∈ natSet S) ZFSet.omega (zfNat.{u} 2)
  have hx : Char x S := fun i b ↦ by
    rw [ZFSet.mem_pairSep]
    have he : (zfNat.{u} b.toNat = zfNat 1 ↔ zfNat i ∈ natSet S) ↔ (b = true ↔ i ∈ S) := by
      rw [zfNat_mem_natSet]
      exact iff_congr ⟨fun h ↦ toNat_inj (c := true) h, fun h ↦ by rw [h]; rfl⟩ Iff.rfl
    rw [← he]
    constructor
    · rintro ⟨_, -, _, -, h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact h'
    · exact fun h ↦ ⟨_, zfNat_mem_omega i, _, toNat_mem_two b, rfl, h⟩
  refine ⟨x, mem_cantorRealsIn.mpr ⟨pairSep_mem (by zfdef) hω h2, fun z hz ↦ ?_, fun z hz ↦ ?_⟩, hx⟩
  · obtain ⟨i, hi, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hz
    refine ⟨zfNat (decide (i ∈ S)).toNat, (hx i _).mpr (by simp), fun y hy ↦ ?_⟩
    obtain ⟨_, -, _, hb, he, -⟩ := ZFSet.mem_pairSep.mp hy
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨b, rfl⟩ := exists_bool hb
    have := (hx i b).mp hy
    congr 2
    cases b <;> simpa using this

/-- The branches of a tree, in terms of lists. -/
theorem inTreeBody_iff {x T : ZFSet.{u}} {S : Set ℕ} (hx : Char x S) :
    InTreeBody x T ↔ ∀ l : List Bool, (∀ m b, l[m]? = some b → (b = true ↔ m ∈ S)) → seq l ∈ T := by
  have hl (l : List Bool) : seq l ⊆ x ↔ ∀ m b, l[m]? = some b → (b = true ↔ m ∈ S) := by
    refine ⟨fun h m b hb ↦ (hx m b).mp (h (pair_mem_seq.mpr hb)), fun h z hz ↦ ?_⟩
    obtain ⟨i, b, hb, rfl⟩ := mem_seq.mp hz
    exact (hx i b).mpr (h i b hb)
  refine ⟨fun h l h' ↦ h _ (seq_mem l) ((hl l).mpr h'), fun h s hs hsx ↦ ?_⟩
  obtain ⟨l, rfl⟩ := exists_seq_eq hs
  exact h l ((hl l).mp hsx)

/-- A set of strings in the model is arithmetical. -/
private theorem ar_seq {T : ZFSet.{u}} (hT : T ∈ W) :
    Ar (reals W) fun l : List Bool ↦ seq l ∈ T := by
  have hA := arithClosed_reals (V := W)
  obtain ⟨ρ, hρ, h⟩ := MeasuredQSet.exists_rel (M := W) (R := fun n i b ↦
    ∃ (l : List Bool) (c : Bool), encode l = n ∧ l[i]? = some c ∧ encode c = b) (by arith hA)
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have hB : rndBinSeqs.{u} ∈ W := rndBinSeqs_mem
  have hn (l : List Bool) (i b : ℕ) : ZFSet.pair (zfNat.{u} (encode l))
      (ZFSet.pair (zfNat i) (zfNat b)) ∈ ρ ↔ ZFSet.pair (zfNat i) (zfNat b) ∈ seq l := by
    rw [h, mem_seq]
    have he (c : Bool) : encode c = c.toNat := by cases c <;> rfl
    constructor
    · rintro ⟨l', c, hl, hc, rfl⟩
      exact ⟨i, c, encode_injective hl ▸ hc, by rw [he]⟩
    · rintro ⟨i', c, hc, h'⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h'
      exact ⟨l, c, rfl, zfNat_injective h1 ▸ hc, (he c).trans (zfNat_injective h2).symm⟩
  have h1 : {n : ℕ | ∃ s ∈ rndBinSeqs.{u}, s ∈ T ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      ZFSet.pair (zfNat n) (ZFSet.pair i b) ∈ ρ ↔ ZFSet.pair i b ∈ s} ∈ reals W :=
    mem_reals (P := fun n ↦ ∃ s ∈ rndBinSeqs.{u}, s ∈ T ∧ ∀ i ∈ ZFSet.omega.{u},
      ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair i b) ∈ ρ ↔ ZFSet.pair i b ∈ s)
      (by zfdef) fun _ ↦ Iff.rfl
  refine ((RandomGuess.ar_mem h1).comp hA (f := fun l : List Bool ↦ encode l) Primrec.encode).of_iff
    fun l ↦ ?_
  constructor
  · rintro ⟨s, hs, hsT, hs'⟩
    obtain ⟨l', rfl⟩ := exists_seq_eq hs
    suffices l = l' from this ▸ hsT
    refine List.ext_getElem? fun i ↦ Option.ext fun b ↦ ?_
    rw [← pair_mem_seq.{u}, ← pair_mem_seq.{u},
      ← hs' _ (zfNat_mem_omega i) _ (zfNat_mem_omega _), hn]
  · refine fun hl ↦ ⟨_, seq_mem l, hl, fun i hi b hb ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    exact hn l i b

/-! ### The last model -/

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {G : Set ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- A family of `ℵ₁` subsets of a countable set belongs to an earlier stage. -/
theorem exists_stage_family {A 𝒜 : ZFSet.{u}} (hA : A ∈ N.carrier)
    (hc : IsCountableIn N.carrier A) (h𝒜 : 𝒜 ∈ (N.extend _ hG).carrier) (hs : ∀ X ∈ 𝒜, X ⊆ A)
    (hi : HasInjectionIn (N.extend _ hG).carrier 𝒜 (aleph1In (N.extend _ hG).carrier)) :
    ∃ β, ∃ hβ : β ∈ aleph2In N.carrier, ∀ X ∈ 𝒜, X ∈ St hG (B.index_succ hβ) := by
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨β, hβ, h⟩ := fsIter_aleph1_subset_stage N B.mem B.func hA
    (hasInjectionIn_trans hA omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))) hG h𝒜
    (fun X hX ↦ (mem_powersetIn (hsub hA)).mpr ⟨trans h𝒜 hX, hs X hX⟩) hi
  exact ⟨β, hβ, fun X hX ↦ st_mono hG (B.index_succ hβ) (B.index_lt hβ)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (h X hX)⟩

/-- Cohen reals over arbitrarily late stages escape any proposed small cover. -/
theorem not_meagreCovering_of_cohen (hc : ∀ β ∈ aleph2In N.carrier,
    ∃ δ, ∃ hδ : B.Index δ, β ∈ δ ∧ HasCohen (St hG hδ) (N.extend _ hG).carrier) :
    ¬ MeagreCoveringEqAleph1In (N.extend _ hG).carrier := by
  rintro ⟨ℱ, hℱ, hi, hn, hcover⟩
  obtain ⟨β, hβ, h⟩ := exists_stage_family hG rndBinSeqs_mem isCountableIn_rndBinSeqs hℱ
    (fun T hT ↦ (hn T hT).1) hi
  obtain ⟨δ, hδ, hβδ, S, hS, hST⟩ := hc β hβ
  have hsub : insert β β ⊆ δ := fun _ hz ↦
    (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hβδ) ((B.index_ordinal hδ).isTransitive _ hβδ ·)
  obtain ⟨x, hx, hxS⟩ := exists_point hS
  obtain ⟨T, hT, hxT⟩ := hcover x hx
  have ht : T ∈ St hG hδ := st_mono hG hδ (B.index_succ hβ) hsub (h T hT)
  obtain ⟨ρ, hρ, hρS⟩ := hST _ (ar_seq ht) fun σ ↦ by
    obtain ⟨t, ht, hσt, htT⟩ := (hn T hT).2 _ (seq_mem σ)
    obtain ⟨ρ, rfl⟩ := exists_seq_eq ht
    exact ⟨ρ, seq_subset.mp hσt, htT⟩
  exact hρ ((inTreeBody_iff hxS).mp hxT ρ hρS)

/-- **The covering number.** In the last model `ℵ₁` closed nowhere dense sets do not cover Cantor
space. -/
theorem not_meagreCovering_tower (ok : D.Ok N.carrier) (ht : IsTower D B) :
    ¬ MeagreCoveringEqAleph1In (N.extend _ hG).carrier :=
  not_meagreCovering_of_cohen hG fun _ hβ ↦
    ⟨_, B.index_succ hβ, ZFSet.mem_insert _ _, exists_cohen hG ok ht hβ⟩

/-- Suppose that each stage has two indices of a definable family of relations with
arbitrarily late matches at positions `j < i`. If every real of that stage eventually
agrees at matching positions, the old reals lie in a countable union of closed nowhere
dense sets in the final model. -/
theorem not_meagreUniformity_of_matches (p : ZFSet.{u} → ℕ → ℕ → Prop)
    (hdef : ∃ P, Definable3 (N.extend _ hG).carrier P ∧
      ∀ β i y, P β (zfNat i) (zfNat y) ↔ p β i y)
    (hm : ∀ α, ∀ hα : α ∈ aleph2In N.carrier, ∃ β ∈ aleph2In N.carrier,
      ∃ ζ ∈ aleph2In N.carrier,
        (∀ m : ℕ, ∃ i, m ≤ i ∧ ∃ j, j < i ∧ ∃ y, p ζ i y ∧ p β j y) ∧
        ∀ S ∈ reals (St hG (B.index_succ hα)), ∃ k, ∀ i, k ≤ i →
          ∀ y j, p ζ i y → p β j y → (i ∈ S ↔ j ∈ S)) :
    ¬ MeagreUniformityEqAleph1In (N.extend _ hG).carrier := by
  rintro ⟨X, hX, hi, hs, hn⟩
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have h2 : zfNat.{u} 2 ∈ N.carrier := trans hw (zfNat_mem_omega 2)
  have hwc := isCountableIn_prod hw h2 isCountableIn_omega (isCountableIn_zfNat 2)
  obtain ⟨α, hα, h⟩ := exists_stage_family hG (prod_mem hw h2) hwc hX
    (fun x hx ↦ (mem_cantorRealsIn.mp (hs hx)).2.1) hi
  obtain ⟨β, hβ, ζ, hζ, hlt, hcoh⟩ := hm α hα
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hβV := hsub (trans aleph2In_mem hβ)
  have hζV := hsub (trans aleph2In_mem hζ)
  have hωV := hsub hw
  have hBV : rndBinSeqs.{u} ∈ (N.extend _ hG).carrier := rndBinSeqs_mem
  obtain ⟨P, hP, hPt⟩ := hdef
  -- From `k` onwards require equal bits at matching positions.
  let Q (k s : ZFSet.{u}) : Prop := ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ∀ y ∈ ZFSet.omega.{u}, k ⊆ i → P ζ i y → P β j y →
      ∀ b ∈ ZFSet.omega.{u}, ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair i b ∈ s → ZFSet.pair j c ∈ s →
        b = c
  have hQd : Definable2 (N.extend _ hG).carrier Q := by
    simp only [Q]
    zfdef [hP]
  have hQ (k : ℕ) (l : List Bool) : Q (zfNat k) (seq l) ↔ ∀ i j y, k ≤ i →
      p ζ i y → p β j y →
        ∀ b c, l[i]? = some b → l[j]? = some c → b = c := by
    constructor
    · intro h i j y hi h1 h2 b c hb hc
      exact toNat_inj (h _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ (zfNat_mem_omega y)
        (zfNat_subset_iff.mpr hi) ((hPt _ _ _).mpr h1) ((hPt _ _ _).mpr h2) _ (zfNat_mem_omega _) _
        (zfNat_mem_omega _) (pair_mem_seq.mpr hb) (pair_mem_seq.mpr hc))
    · intro h i hi j hj y hy hki h1 h2 b _ c _ hb hc
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
      obtain ⟨i', b', hb', he⟩ := mem_seq.mp hb
      obtain ⟨j', c', hc', he'⟩ := mem_seq.mp hc
      obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain rfl := zfNat_injective h3
      obtain rfl := zfNat_injective h4
      rw [h i j y (zfNat_subset_iff.mp hki) ((hPt _ _ _).mp h1) ((hPt _ _ _).mp h2) b' c' hb' hc']
  let R (T k : ZFSet.{u}) : Prop := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ Q k s
  have hR : Definable2 (N.extend _ hG).carrier R := by
    simp only [R]
    zfdef [hQd]
  have hℱ := sep_mem_of_definable (P := fun T ↦ ∃ k ∈ ZFSet.omega.{u}, R T k) (by zfdef [hR])
    (powersetIn_mem hBV)
  have hℱs {T : ZFSet.{u}} (hT : T ∈ ZFSet.sep (fun T ↦ ∃ k ∈ ZFSet.omega.{u}, R T k)
      (powersetIn (N.extend _ hG).carrier rndBinSeqs)) : T ⊆ rndBinSeqs :=
    ((mem_powersetIn hBV).mp (ZFSet.mem_sep.mp hT).1).2
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hℱ hωV hR
    fun T hT ↦ (ZFSet.mem_sep.mp hT).2
  obtain ⟨x, hxX, hxT⟩ : ∃ x ∈ X, ∀ T ∈ ZFSet.sep (fun T ↦ ∃ k ∈ ZFSet.omega.{u}, R T k)
      (powersetIn (N.extend _ hG).carrier rndBinSeqs), ¬ InTreeBody x T := by
    refine hn _ hℱ ⟨F, hF, hFf, fun T hT T' hT' k _ h1 h2 ↦ ?_⟩ fun T hT ↦
      ⟨hℱs hT, fun s hs ↦ ?_⟩
    · have h3 := hFR T hT
      have h4 := hFR T' hT'
      rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h1] at h3
      rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h2] at h4
      exact ZFSet.ext fun s ↦ ⟨fun hs ↦ (h4 s (hℱs hT hs)).mpr ((h3 s (hℱs hT hs)).mp hs),
        fun hs ↦ (h3 s (hℱs hT' hs)).mpr ((h4 s (hℱs hT' hs)).mp hs)⟩
    · obtain ⟨-, k, hk, hTk⟩ := ZFSet.mem_sep.mp hT
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨l, rfl⟩ := exists_seq_eq hs
      obtain ⟨i, hi, j, hj, y, h1, h2⟩ := hlt (max k l.length)
      let c (m : ℕ) : Bool := (l[m]?).getD false
      let ρ : List Bool := List.ofFn fun m : Fin (i + 1) ↦ if m.val = i then !c j else c m
      have hρ (m : ℕ) (hm : m < i + 1) : ρ[m]? = some (if m = i then !c j else c m) := by
        rw [List.getElem?_eq_getElem (by rwa [List.length_ofFn]), List.getElem_ofFn]
      refine ⟨seq ρ, seq_mem ρ, seq_subset.mpr (List.prefix_iff_getElem?.mpr fun m hm ↦ ?_),
        fun hρT ↦ ?_⟩
      · rw [hρ m (by omega), ite_eq_right (by omega)]
        simp [c, hm]
      · have := (hQ k ρ).mp ((hTk _ (seq_mem ρ)).mp hρT) i j y (by omega) h1 h2 _ _
          (hρ i (by omega)) (hρ j (by omega))
        rw [ite_eq_left rfl, ite_eq_right hj.ne] at this
        cases hc : c j <;> simp [hc] at this
  obtain ⟨-, hxf⟩ := mem_cantorRealsIn.mp (hs hxX)
  obtain ⟨S, hS, hxS⟩ := exists_set (mem_cantorRealsIn.mpr ⟨h x hxX, hxf⟩)
  obtain ⟨k, hk⟩ := hcoh S hS
  have hkV := trans hωV (zfNat_mem_omega k)
  have hT := sep_mem_of_definable (P := Q (zfNat k)) (by zfdef [hQd]) hBV
  refine hxT _ (ZFSet.mem_sep.mpr ⟨(mem_powersetIn hBV).mpr ⟨hT, ZFSet.sep_subset⟩, _,
    zfNat_mem_omega k, fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩)
    ((inTreeBody_iff hxS).mpr fun l hl ↦ ZFSet.mem_sep.mpr ⟨seq_mem l, (hQ k l).mpr ?_⟩)
  intro i j y hi h1 h2 b c hb hc
  exact Bool.eq_iff_iff.mpr ((hl i b hb).trans ((hk i hi y j h1 h2).trans (hl j c hc).symm))

/-- **The uniformity of the meagre ideal.** In the last model each set of `ℵ₁` elements of Cantor
space is meagre. -/
theorem not_meagreUniformity_tower (ok : D.Ok N.carrier) (hD : D.Full N.carrier)
    (ht : IsTower D B) : ¬ MeagreUniformityEqAleph1In (N.extend _ hG).carrier :=
  not_meagreUniformity_of_matches hG (tow D G)
    (exists_definable_tow ok B.index_top hG) fun β hβ ↦
    ⟨β, hβ, _, succ_mem_aleph2In hβ, exists_match_lt hG ok ht hβ,
      fun _ ↦ exists_match hG ok hD ht hβ⟩

end TopologyByExample.Forcing.Tower
