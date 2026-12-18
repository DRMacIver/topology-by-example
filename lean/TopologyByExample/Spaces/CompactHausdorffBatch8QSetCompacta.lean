/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
public import TopologyByExample.Theorems.SparseTwin085
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Q-set Mrówka–Cantor-tree compactification under `MA(σ-centred) ∧ ¬CH`

This file formalizes, under `MA(σ-centred) ∧ ¬CH`:

1. **Silver's `Q`-set theorem on Cantor space `ℕ → Bool`**
   (`exists_gDelta_cantor_of_maSigmaCentred_not_ch`,
   `exists_fSigma_cantor_of_maSigmaCentred_not_ch`): every subset of any `Q ⊆ (ℕ → Bool)` of
   cardinality at most `ℵ₁` is a relative `G_δ` and a relative `F_σ` in `Q`.
2. **General complete-normality helpers**:
   * The countable-union separation lemma (`separated_of_countable_open_covers`).
   * Preservation of `CompletelyNormalSpace` by the one-point compactification of any weakly
     locally compact Hausdorff completely normal space
     (`completelyNormalSpace_onePoint_of_locallyCompact_t2`).
3. **The Mrówka–Cantor-tree space `MrowkaQSet Q`** (nodes `List Bool` plus tips `↥Q`, using the
   Cantor-tree almost disjoint family indexed by `Q ⊆ (ℕ → Bool)`): locally compact, Hausdorff,
   separable, scattered, zero-dimensional, first-countable, and completely normal under
   `MA(σ-centred) ∧ ¬CH` whenever `#Q ≤ ℵ₁` (and neither hereditarily separable nor paracompact
   when `Q` is uncountable).
4. **The compactification `TopologyByExample.MrowkaQSetCompact.Space hMA hNCH`**
   (`OnePoint (MrowkaQSet cantorQ)` for a fixed `cantorQ ⊆ (ℕ → Bool)` of cardinality `ℵ₁`),
   establishing its full property profile:
   * `CompactSpace`, `T2Space`, `Nonempty`, `Nontrivial`,
   * `CardinalityAtMostContinuum`, `WeightAtMostContinuum`,
   * `SeparableSpace`, `ScatteredSpace`, `ZeroDimensionalSpace`,
   * `CompletelyNormalSpace` (via Heath–Silver normality from the `Q`-set property),
   * `FrechetUrysohnSpace` (via `𝔭 = 𝔠 > ℵ₁` from `MA(σ-centred) ∧ ¬CH`),
   * `¬HereditarilySeparableSpace`, `¬FirstCountableTopology`, `¬PerfectlyNormalSpace`, and
     `¬HereditarilyParacompactSpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint
open scoped TopologyByExample

namespace TopologyByExample.MrowkaQSetConstruction

/-! ## Section 1: Binary tree prefixes, cylinders, and Silver's `Q`-set theorem on `ℕ → Bool` -/

/-- The length-`n` prefix of an infinite binary sequence `q : ℕ → Bool` as a `List Bool`. -/
def branchPrefix (q : ℕ → Bool) (n : ℕ) : List Bool :=
  List.ofFn (fun i : Fin n ↦ q i)

@[simp]
lemma branchPrefix_length (q : ℕ → Bool) (n : ℕ) : (branchPrefix q n).length = n :=
  List.length_ofFn

lemma branchPrefix_eq_iff (q₁ q₂ : ℕ → Bool) (n₁ n₂ : ℕ) :
    branchPrefix q₁ n₁ = branchPrefix q₂ n₂ ↔ n₁ = n₂ ∧ ∀ i < n₁, q₁ i = q₂ i := by
  constructor
  · intro h
    have hlen : n₁ = n₂ := by
      have := congrArg List.length h
      simpa only [branchPrefix_length] using this
    subst hlen
    refine ⟨rfl, fun i hi ↦ ?_⟩
    have hget := congrArg (fun l : List Bool ↦ l[i]?) h
    simpa only [branchPrefix, List.length_ofFn, hi, getElem?_pos, List.getElem_ofFn,
        Option.some.injEq] using hget
  · rintro ⟨rfl, h⟩
    apply List.ext_getElem
    · simp only [branchPrefix_length]
    · intro i hi₁ _
      have hi : i < n₁ := by simpa only [branchPrefix_length] using hi₁
      simp only [branchPrefix, List.getElem_ofFn, h i hi]

lemma branchPrefix_eq_of_le {q₁ q₂ : ℕ → Bool} {n₁ n₂ k : ℕ}
    (h : branchPrefix q₁ n₁ = branchPrefix q₂ n₂) (hk : k ≤ n₁) :
    branchPrefix q₁ k = branchPrefix q₂ k := by
  rw [branchPrefix_eq_iff] at h ⊢
  exact ⟨rfl, fun i hi ↦ h.2 i (lt_of_lt_of_le hi hk)⟩

/-- Basic clopen cylinder `[s]` in Cantor space `ℕ → Bool` determined by `s : List Bool`. -/
def cyl (s : List Bool) : Set (ℕ → Bool) :=
  {f : ℕ → Bool | branchPrefix f s.length = s}

lemma mem_cyl_branchPrefix_iff (f q : ℕ → Bool) (k : ℕ) :
    f ∈ cyl (branchPrefix q k) ↔ ∀ i < k, f i = q i := by
  simp only [cyl, mem_ofPred_eq, branchPrefix_length, branchPrefix_eq_iff, true_and]

lemma self_mem_cyl_branchPrefix (q : ℕ → Bool) (k : ℕ) : q ∈ cyl (branchPrefix q k) :=
  (mem_cyl_branchPrefix_iff q q k).2 fun _ _ ↦ rfl

lemma isOpen_cyl (s : List Bool) : IsOpen (cyl s) := by
  have hEq : cyl s = ⋂ i : Fin s.length, (fun f : ℕ → Bool ↦ f i.val) ⁻¹' {s[i.val]} := by
    ext f
    simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    constructor
    · intro h i
      have hget := congrArg (fun l : List Bool ↦ l[i.val]?) h
      simpa only [branchPrefix, List.length_ofFn, i.isLt, getElem?_pos, List.getElem_ofFn,
          Option.some.injEq] using hget
    · intro h
      apply List.ext_getElem
      · simp only [branchPrefix_length]
      · intro i hi₁ _
        have hi : i < s.length := by simpa only [branchPrefix_length] using hi₁
        simpa [branchPrefix] using h ⟨i, hi⟩
  rw [hEq]
  exact isOpen_iInter_of_finite fun i ↦ (isOpen_discrete _).preimage (continuous_apply i.val)

lemma exists_cyl_branchPrefix_subset {U : Set (ℕ → Bool)} (hUo : IsOpen U) {q : ℕ → Bool}
    (hqU : q ∈ U) : ∃ k : ℕ, cyl (branchPrefix q k) ⊆ U := by
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo q hqU
  let k : ℕ := I.sup id + 1
  refine ⟨k, fun f hf ↦ hIU ?_⟩
  intro i hiI
  have hik : i < k := Nat.lt_succ_of_le (Finset.le_sup (f := id) hiI)
  have hfi : f i = q i := (mem_cyl_branchPrefix_iff f q k).1 hf i hik
  rw [hfi]
  exact (hu i hiI).2

section SilverCantorQSet

private structure CantorQSetCond (Q S : Set (ℕ → Bool)) where
  openIdx : Finset (ℕ × List Bool)
  avoid : Finset (↥(Q \ S) × ℕ)
  hvalid : ∀ u ∈ openIdx, ∀ v ∈ avoid, u.1 = v.2 → v.1.val ∉ cyl u.2

private instance instPreorderCantorQSetCond (Q S : Set (ℕ → Bool)) :
    Preorder (CantorQSetCond Q S) where
  le p q := p.openIdx ⊆ q.openIdx ∧ p.avoid ⊆ q.avoid
  le_refl _ := ⟨subset_rfl, subset_rfl⟩
  le_trans _ _ _ h1 h2 := ⟨h1.1.trans h2.1, h1.2.trans h2.2⟩

private instance instNonemptyCantorQSetCond (Q S : Set (ℕ → Bool)) :
    Nonempty (CantorQSetCond Q S) :=
  ⟨⟨∅, ∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩⟩

private lemma cantorQSetCond_sigmaCentred (Q S : Set (ℕ → Bool)) :
    SetTheory.IsSigmaCentred (CantorQSetCond Q S) := by
  classical
  refine ⟨range (fun O : Finset (ℕ × List Bool) ↦ {p : CantorQSetCond Q S | p.openIdx = O}),
    countable_range _, ?_, ?_⟩
  · rintro _ ⟨O, rfl⟩ F hF
    have hO : ∀ p ∈ F, p.openIdx = O := fun p hp ↦ hF (Finset.mem_coe.2 hp)
    refine ⟨⟨O, F.biUnion (fun p ↦ p.avoid), fun u hu v hv huv ↦ ?_⟩,
      fun p hp ↦ ⟨(hO p hp).subset, Finset.subset_biUnion_of_mem _ hp⟩⟩
    obtain ⟨p, hpF, hvp⟩ := Finset.mem_biUnion.1 hv
    exact p.hvalid u (hO p hpF ▸ hu) v hvp huv
  · exact eq_univ_of_forall fun p ↦
      mem_sUnion.2 ⟨{q | q.openIdx = p.openIdx}, ⟨p.openIdx, rfl⟩, rfl⟩

/-- **Silver's `Q`-set theorem on Cantor space under `MA(σ-centred) ∧ ¬CH`**: every subset of
`Q ⊆ (ℕ → Bool)` of cardinality at most `ℵ₁` is a relative `G_δ` in `Q`. -/
theorem exists_gDelta_cantor_of_maSigmaCentred_not_ch
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q S : Set (ℕ → Bool)} (hQ : #Q ≤ Cardinal.aleph 1) (hSQ : S ⊆ Q) :
    ∃ G : ℕ → Set (ℕ → Bool), (∀ n, IsOpen (G n)) ∧ S = Q ∩ ⋂ n, G n := by
  classical
  let Din (q : ↥S) (n : ℕ) : Set (CantorQSetCond Q S) :=
    {p | ∃ s : List Bool, (n, s) ∈ p.openIdx ∧ q.val ∈ cyl s}
  let Dout (q : ↥(Q \ S)) : Set (CantorQSetCond Q S) :=
    {p | ∃ n : ℕ, (q, n) ∈ p.avoid}
  let f : (↥S × ℕ) ⊕ ↥(Q \ S) → Set (CantorQSetCond Q S) := fun
    | Sum.inl (q, n) => Din q n
    | Sum.inr q => Dout q
  let 𝒟 : Set (Set (CantorQSetCond Q S)) := range f
  have h𝒟 : ∀ d ∈ 𝒟, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨⟨q, n⟩ | q, rfl⟩
    · refine ⟨fun _ _ hpq ⟨s, hs, hq⟩ ↦ ⟨s, hpq.1 hs, hq⟩, fun p ↦ ?_⟩
      let bad : Finset (ℕ → Bool) := (p.avoid.filter (fun v ↦ v.2 = n)).image (fun v ↦ v.1.val)
      have hqnot : q.val ∉ bad := by
        intro hmem
        obtain ⟨v, _, hveq⟩ := Finset.mem_image.1 hmem
        exact v.1.property.2 (hveq ▸ q.property)
      have hopen : IsOpen (bad : Set (ℕ → Bool))ᶜ := bad.finite_toSet.isClosed.isOpen_compl
      obtain ⟨k, hksub⟩ := exists_cyl_branchPrefix_subset hopen hqnot
      let s : List Bool := branchPrefix q.val k
      refine ⟨⟨insert (n, s) p.openIdx, p.avoid, fun u hu v hv huv ↦ ?_⟩,
        ⟨s, Finset.mem_insert_self _ _, self_mem_cyl_branchPrefix q.val k⟩,
        Finset.subset_insert _ _, subset_rfl⟩
      rcases Finset.mem_insert.1 hu with rfl | hup
      · intro hmem
        exact hksub hmem (Finset.mem_image.2 ⟨v, Finset.mem_filter.2 ⟨hv, huv.symm⟩, rfl⟩)
      · exact p.hvalid u hup v hv huv
    · refine ⟨fun _ _ hpq ⟨n, hn⟩ ↦ ⟨n, hpq.2 hn⟩, fun p ↦ ?_⟩
      let n : ℕ := (p.openIdx.image Prod.fst).sup id + 1
      have hne : ∀ u ∈ p.openIdx, u.1 ≠ n := fun u hu hEq ↦ by
        have hle : u.1 ≤ (p.openIdx.image Prod.fst).sup id :=
          Finset.le_sup (f := id) (Finset.mem_image_of_mem Prod.fst hu)
        omega
      refine ⟨⟨p.openIdx, insert (q, n) p.avoid, fun u hu v hv huv ↦ ?_⟩,
        ⟨n, Finset.mem_insert_self _ _⟩, subset_rfl, Finset.subset_insert _ _⟩
      rcases Finset.mem_insert.1 hv with rfl | hvp
      · exact (hne u hu huv).elim
      · exact p.hvalid u hu v hvp huv
  have hlt : Cardinal.aleph 1 < 𝔠 :=
    lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm
  have h𝒟_lt : #𝒟 < 𝔠 := by
    have hS : #S ≤ Cardinal.aleph 1 := (Cardinal.mk_le_mk_of_subset hSQ).trans hQ
    have hQS : #(Q \ S : Set (ℕ → Bool)) ≤ Cardinal.aleph 1 :=
      (Cardinal.mk_le_mk_of_subset sdiff_subset).trans hQ
    have h1 : #((↥S × ℕ) ⊕ ↥(Q \ S)) ≤ Cardinal.aleph 1 := by
      have hEq : #((↥S × ℕ) ⊕ ↥(Q \ S)) = #S * ℵ₀ + #(Q \ S : Set (ℕ → Bool)) := by
        simp only [mk_sum, lift_eq_id, mk_prod, id_eq, mk_eq_aleph0]
      rw [hEq]
      have ha1 : ℵ₀ ≤ Cardinal.aleph 1 := Cardinal.aleph0_lt_aleph_one.le
      calc #S * ℵ₀ + #(Q \ S : Set (ℕ → Bool))
          ≤ Cardinal.aleph 1 * Cardinal.aleph 1 + Cardinal.aleph 1 :=
            add_le_add (mul_le_mul' hS ha1) hQS
        _ = Cardinal.aleph 1 + Cardinal.aleph 1 := by rw [Cardinal.mul_eq_self ha1]
        _ = Cardinal.aleph 1 := Cardinal.add_eq_self ha1
    exact ((Cardinal.mk_range_le).trans h1).trans_lt hlt
  obtain ⟨G, hGfilt, hGmeet⟩ := hMA #𝒟 h𝒟_lt (CantorQSetCond Q S)
    (cantorQSetCond_sigmaCentred Q S) 𝒟 h𝒟 le_rfl
  let U : ℕ → Set (ℕ → Bool) :=
    fun n ↦ ⋃ s ∈ {s : List Bool | ∃ p ∈ G, (n, s) ∈ p.openIdx}, cyl s
  refine ⟨U, fun n ↦ isOpen_biUnion fun s _ ↦ isOpen_cyl s, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_iInter]
  constructor
  · intro hxS
    refine ⟨hSQ hxS, fun n ↦ ?_⟩
    obtain ⟨p, hpG, s, hs, hxq⟩ := hGmeet (Din ⟨x, hxS⟩ n) ⟨Sum.inl (⟨x, hxS⟩, n), rfl⟩
    exact mem_iUnion₂.2 ⟨s, ⟨p, hpG, hs⟩, hxq⟩
  · rintro ⟨hxQ, hxU⟩
    by_contra hxnotS
    obtain ⟨p, hpG, n, hn⟩ := hGmeet (Dout ⟨x, hxQ, hxnotS⟩) ⟨Sum.inr ⟨x, hxQ, hxnotS⟩, rfl⟩
    obtain ⟨s, ⟨q, hqG, hs⟩, hxs⟩ := mem_iUnion₂.1 (hxU n)
    obtain ⟨r, -, hpr, hqr⟩ := hGfilt.2.1 p hpG q hqG
    exact r.hvalid (n, s) (hqr.1 hs) (⟨x, hxQ, hxnotS⟩, n) (hpr.2 hn) rfl hxs

/-- Under `MA(σ-centred) ∧ ¬CH`, every subset of `Q ⊆ (ℕ → Bool)` of cardinality at most `ℵ₁` is
a relative `F_σ` in `Q`. -/
theorem exists_fSigma_cantor_of_maSigmaCentred_not_ch
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    {Q S : Set (ℕ → Bool)} (hQ : #Q ≤ Cardinal.aleph 1) (hSQ : S ⊆ Q) :
    ∃ F : ℕ → Set (ℕ → Bool), (∀ n, IsClosed (F n)) ∧ S = ⋃ n, F n ∩ Q := by
  obtain ⟨G, hGo, hEq⟩ := exists_gDelta_cantor_of_maSigmaCentred_not_ch hMA hnotCH hQ
    (sdiff_subset : Q \ S ⊆ Q)
  refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl, ?_⟩
  ext x
  simp only [mem_iUnion, mem_inter_iff, mem_compl_iff]
  constructor
  · intro hxS
    have hxnot : x ∉ Q \ S := fun h ↦ h.2 hxS
    rw [hEq] at hxnot
    have hnotall : ¬∀ n, x ∈ G n := fun hall ↦ hxnot ⟨hSQ hxS, mem_iInter.2 hall⟩
    push Not at hnotall
    obtain ⟨n, hn⟩ := hnotall
    exact ⟨n, hn, hSQ hxS⟩
  · rintro ⟨n, hxn, hxQ⟩
    by_contra hxnotS
    have hmem : x ∈ Q ∩ ⋂ k, G k := hEq ▸ ⟨hxQ, hxnotS⟩
    exact hxn (mem_iInter.1 hmem.2 n)

/-- Existence of a subset `Q ⊆ (ℕ → Bool)` of cardinality `ℵ₁`. -/
theorem exists_cantor_subset_aleph_one :
    ∃ Q : Set (ℕ → Bool), #Q = Cardinal.aleph 1 := by
  have hmk : #(ℕ → Bool) = 𝔠 := by
    simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const, lift_eq_id, id_eq,
        mk_eq_aleph0, two_power_aleph0]
  have hle : #(Cardinal.aleph 1).out ≤ #(ℕ → Bool) := by
    rw [Cardinal.mk_out, hmk]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  refine ⟨range e, ?_⟩
  rw [Cardinal.mk_range_eq e e.injective, Cardinal.mk_out]

/-- A fixed subset `cantorQ ⊆ (ℕ → Bool)` of cardinality `ℵ₁`. -/
def cantorQ : Set (ℕ → Bool) :=
  Classical.choose exists_cantor_subset_aleph_one

theorem cantorQ_card : #cantorQ = Cardinal.aleph 1 :=
  Classical.choose_spec exists_cantor_subset_aleph_one

theorem cantorQ_uncountable : ¬cantorQ.Countable := by
  intro hcnt
  have hle : #cantorQ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hcnt
  rw [cantorQ_card] at hle
  exact not_le_of_gt Cardinal.aleph0_lt_aleph_one hle

end SilverCantorQSet

/-! ## Section 2: General complete-normality and paracompactness helpers -/

section GeneralHelpers

/-- Countable-union separation lemma: if `A` and `B` are each covered by countably many open sets
whose closures avoid the other set, then `A` and `B` are separated by disjoint open sets. -/
theorem separated_of_countable_open_covers {Y : Type*} [TopologicalSpace Y]
    {A B : Set Y} {U V : ℕ → Set Y}
    (hUo : ∀ n, IsOpen (U n)) (hVo : ∀ n, IsOpen (V n))
    (hAcov : A ⊆ ⋃ n, U n) (hBcov : B ⊆ ⋃ n, V n)
    (hUB : ∀ n, Disjoint (closure (U n)) B) (hVA : ∀ n, Disjoint (closure (V n)) A) :
    ∃ G H : Set Y, IsOpen G ∧ IsOpen H ∧ A ⊆ G ∧ B ⊆ H ∧ Disjoint G H := by
  let G : Set Y := ⋃ n : ℕ, U n \ ⋃ k ≤ n, closure (V k)
  let H : Set Y := ⋃ n : ℕ, V n \ ⋃ k ≤ n, closure (U k)
  refine ⟨G, H, ?_, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun n ↦ (hUo n).sdiff ?_
    exact isClosed_biUnion_finset (s := Finset.range (n + 1)) (f := fun k ↦ closure (V k))
      (fun _ _ ↦ isClosed_closure) |> fun h ↦ by
        convert h using 1; ext x; simp only [mem_iUnion, exists_prop, Finset.mem_range,
            Order.lt_add_one_iff]
  · refine isOpen_iUnion fun n ↦ (hVo n).sdiff ?_
    exact isClosed_biUnion_finset (s := Finset.range (n + 1)) (f := fun k ↦ closure (U k))
      (fun _ _ ↦ isClosed_closure) |> fun h ↦ by
        convert h using 1; ext x; simp only [mem_iUnion, exists_prop, Finset.mem_range,
            Order.lt_add_one_iff]
  · intro a ha
    obtain ⟨n, han⟩ := mem_iUnion.1 (hAcov ha)
    refine mem_iUnion.2 ⟨n, han, fun hmem ↦ ?_⟩
    obtain ⟨k, _, hak⟩ := mem_iUnion₂.1 hmem
    exact disjoint_left.1 (hVA k) hak ha
  · intro b hb
    obtain ⟨n, hbn⟩ := mem_iUnion.1 (hBcov hb)
    refine mem_iUnion.2 ⟨n, hbn, fun hmem ↦ ?_⟩
    obtain ⟨k, _, hbk⟩ := mem_iUnion₂.1 hmem
    exact disjoint_left.1 (hUB k) hbk hb
  · rw [disjoint_left]
    intro z hzG hzH
    obtain ⟨n, hznU, hznNotV⟩ := mem_iUnion.1 hzG
    obtain ⟨m, hzmV, hzmNotU⟩ := mem_iUnion.1 hzH
    rcases le_total m n with hmn | hnm
    · exact hznNotV (mem_iUnion₂.2 ⟨m, hmn, subset_closure hzmV⟩)
    · exact hzmNotU (mem_iUnion₂.2 ⟨n, hnm, subset_closure hznU⟩)

/-- The one-point compactification of any weakly locally compact, Hausdorff, completely normal
space is completely normal. -/
theorem completelyNormalSpace_onePoint_of_locallyCompact_t2 {X : Type*} [TopologicalSpace X]
    [T2Space X] [WeaklyLocallyCompactSpace X] [CompletelyNormalSpace X] :
    CompletelyNormalSpace (OnePoint X) := by
  have : T2Space (OnePoint X) := t2Space_onePoint
  have : RegularSpace (OnePoint X) := inferInstance
  have hsep_fin : ∀ {A B : Set (OnePoint X)},
      Disjoint (closure A) B → Disjoint A (closure B) →
      (∞ : OnePoint X) ∉ A → (∞ : OnePoint X) ∉ B →
      ∃ U V : Set (OnePoint X), IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
    intro A B hAB hBA hinfA hinfB
    let A₀ : Set X := ((↑) : X → OnePoint X) ⁻¹' A
    let B₀ : Set X := ((↑) : X → OnePoint X) ⁻¹' B
    have hAB₀ : Disjoint (closure A₀) B₀ := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image]
      have himg : ((↑) : X → OnePoint X) '' A₀ = A := by
        ext z
        cases z with
        | infty => simp only [mem_image, coe_ne_infty, and_false, exists_false, hinfA]
        | coe x => simp only [mem_image, mem_preimage, some_eq_iff, exists_eq_right, A₀]
      rw [himg]
      exact hAB.preimage _
    have hBA₀ : Disjoint A₀ (closure B₀) := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image]
      have himg : ((↑) : X → OnePoint X) '' B₀ = B := by
        ext z
        cases z with
        | infty => simp only [mem_image, coe_ne_infty, and_false, exists_false, hinfB]
        | coe x => simp only [mem_image, mem_preimage, some_eq_iff, exists_eq_right, B₀]
      rw [himg]
      exact hBA.preimage _
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hAB₀ hBA₀)
    refine ⟨(↑) '' U₀, (↑) '' V₀,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ hU₀,
      OnePoint.isOpenEmbedding_coe.isOpenMap _ hV₀, ?_, ?_,
      disjoint_image_of_injective OnePoint.coe_injective hUV₀⟩
    · intro z hzA
      cases z with
      | infty => exact (hinfA hzA).elim
      | coe x => exact ⟨x, hAU₀ hzA, rfl⟩
    · intro z hzB
      cases z with
      | infty => exact (hinfB hzB).elim
      | coe x => exact ⟨x, hBV₀ hzB, rfl⟩
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  by_cases hinfA : (∞ : OnePoint X) ∈ A
  · have hinfNotB : (∞ : OnePoint X) ∉ closure B := disjoint_left.1 hBA hinfA
    obtain ⟨K, hKnhds, hKc, hKB⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hinfNotB)
    obtain ⟨W, hWK, hWo, hinfW⟩ := mem_nhds_iff.1 hKnhds
    have hWcl : closure W ⊆ (closure B)ᶜ := (closure_minimal hWK hKc).trans hKB
    have hA'B : Disjoint (closure (A \ {∞})) B :=
      hAB.mono_left (closure_mono sdiff_subset)
    have hBA' : Disjoint (A \ {∞}) (closure B) :=
      hBA.mono_left sdiff_subset
    obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
      hsep_fin hA'B hBA' (fun h ↦ h.2 rfl) (fun h ↦ hinfNotB (subset_closure h))
    refine ⟨U ∪ W, V ∩ (closure W)ᶜ, hUo.union hWo, hVo.inter isClosed_closure.isOpen_compl,
      ?_, ?_, ?_⟩
    · intro z hzA
      by_cases hz : z = ∞
      · exact Or.inr (hz ▸ hinfW)
      · exact Or.inl (hAU ⟨hzA, hz⟩)
    · intro z hzB
      exact ⟨hBV hzB, fun hzW ↦ hWcl hzW (subset_closure hzB)⟩
    · rw [disjoint_left]
      rintro z (hzU | hzW) ⟨hzV, hzNotW⟩
      · exact disjoint_left.1 hUV hzU hzV
      · exact hzNotW (subset_closure hzW)
  · by_cases hinfB : (∞ : OnePoint X) ∈ B
    · have hinfNotA : (∞ : OnePoint X) ∉ closure A := disjoint_right.1 hAB hinfB
      obtain ⟨K, hKnhds, hKc, hKA⟩ :=
        exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hinfNotA)
      obtain ⟨W, hWK, hWo, hinfW⟩ := mem_nhds_iff.1 hKnhds
      have hWcl : closure W ⊆ (closure A)ᶜ := (closure_minimal hWK hKc).trans hKA
      have hAB' : Disjoint (closure A) (B \ {∞}) :=
        hAB.mono_right sdiff_subset
      have hB'A : Disjoint A (closure (B \ {∞})) :=
        hBA.mono_right (closure_mono sdiff_subset)
      obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
        hsep_fin hAB' hB'A hinfA (fun h ↦ h.2 rfl)
      refine ⟨U ∩ (closure W)ᶜ, V ∪ W, hUo.inter isClosed_closure.isOpen_compl, hVo.union hWo,
        ?_, ?_, ?_⟩
      · intro z hzA
        exact ⟨hAU hzA, fun hzW ↦ hWcl hzW (subset_closure hzA)⟩
      · intro z hzB
        by_cases hz : z = ∞
        · exact Or.inr (hz ▸ hinfW)
        · exact Or.inl (hBV ⟨hzB, hz⟩)
      · rw [disjoint_left]
        rintro z ⟨hzU, hzNotW⟩ (hzV | hzW)
        · exact disjoint_left.1 hUV hzU hzV
        · exact hzNotW (subset_closure hzW)
    · exact hsep_fin hAB hBA hinfA hinfB

/-- Every closed discrete subset of a separable paracompact space is countable (ZFC). -/
theorem countable_of_closed_discrete_of_separable_paracompact {Y : Type*} [TopologicalSpace Y]
    [SeparableSpace Y] [ParacompactSpace Y] {L : Set Y} (hLc : IsClosed L)
    (hLdisc : DiscreteTopology L) : L.Countable := by
  classical
  have hopen : ∀ p : L, ∃ U : Set Y, IsOpen U ∧ U ∩ L = {p.val} := fun p ↦ by
    have h1 : IsOpen ({p} : Set L) := isOpen_discrete {p}
    rw [isOpen_induced_iff] at h1
    obtain ⟨U, hUo, hUL⟩ := h1
    refine ⟨U, hUo, ?_⟩
    ext x
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hxU, hxL⟩
      have : (⟨x, hxL⟩ : L) ∈ Subtype.val ⁻¹' U := hxU
      rw [hUL] at this
      exact congrArg Subtype.val this
    · rintro rfl
      have : p ∈ Subtype.val ⁻¹' U := by rw [hUL]; exact rfl
      exact ⟨this, p.property⟩
  choose U hUo hUeq using hopen
  let ι := Option L
  let cov : ι → Set Y := fun
    | Option.none => Lᶜ
    | Option.some p => U p
  have hcov_open : ∀ i, IsOpen (cov i) := fun
    | Option.none => hLc.isOpen_compl
    | Option.some p => hUo p
  have hcov_univ : (⋃ i, cov i) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ L
    · refine mem_iUnion.2 ⟨Option.some ⟨y, hy⟩, ?_⟩
      have : y ∈ U ⟨y, hy⟩ ∩ L := by rw [hUeq ⟨y, hy⟩]; exact rfl
      exact this.1
    · exact mem_iUnion.2 ⟨Option.none, hy⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := precise_refinement cov hcov_open hcov_univ
  have hV_nonempty : ∀ p : L, (V (Option.some p)).Nonempty := fun p ↦ by
    have hp : p.val ∈ ⋃ i, V i := hVcov.symm ▸ mem_univ p.val
    obtain ⟨i, hi⟩ := mem_iUnion.1 hp
    cases i with
    | none => exact (hVref Option.none hi p.property).elim
    | some q =>
      have hq : p.val ∈ U q ∩ L := ⟨hVref (Option.some q) hi, p.property⟩
      rw [hUeq q] at hq
      have hpq : q = p := Subtype.ext hq.symm
      exact ⟨p.val, hpq ▸ hi⟩
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense Y
  have hpick : ∀ p : L, ∃ d : D, d.val ∈ V (Option.some p) := fun p ↦ by
    obtain ⟨y, hyV, hyD⟩ :=
      hDdense.inter_open_nonempty (V (Option.some p)) (hVo (Option.some p)) (hV_nonempty p)
    exact ⟨⟨y, hyD⟩, hyV⟩
  choose φ hφ using hpick
  have hfib_fin : ∀ d : D, {p : L | φ p = d}.Finite := fun d ↦ by
    obtain ⟨W, hWnhds, hWfin⟩ := hVlf d.val
    have hsub : {p : L | φ p = d} ⊆ {p : L | (V (Option.some p) ∩ W).Nonempty} := fun p hp ↦
      ⟨d.val, hp ▸ hφ p, mem_of_mem_nhds hWnhds⟩
    have hfin' : {p : L | (V (Option.some p) ∩ W).Nonempty}.Finite :=
      hWfin.preimage (Option.some_injective L).injOn
    exact hfin'.subset hsub
  have : Countable D := hDcnt.to_subtype
  have hLall : (Set.univ : Set L) = ⋃ d : D, {p : L | φ p = d} := by
    ext p; simp only [mem_univ, iUnion_coe_set, mem_iUnion, mem_ofPred_eq,
        exists_eq_subtype_mk_iff, exists_eq']
  have hcnt : (Set.univ : Set L).Countable :=
    hLall ▸ countable_iUnion fun d ↦ (hfib_fin d).countable
  exact countable_coe_iff.1 (countable_univ_iff.1 hcnt)

end GeneralHelpers

/-! ## Section 3: The Mrówka–Cantor-tree space `MrowkaQSet Q` -/

/-- The locally compact Mrówka–Cantor-tree space `Ψ(A_Q)` with isolated tree nodes `node s`
(`s : List Bool`) and branch tips `tip q` (`q : ↥Q`) approached by `node (branchPrefix q.val n)`. -/
inductive MrowkaQSet (Q : Set (ℕ → Bool)) : Type
  /-- An isolated node of the binary tree `2^{<ω}`. -/
  | node (s : List Bool) : MrowkaQSet Q
  /-- A branch tip indexed by `q ∈ Q`. -/
  | tip (q : ↥Q) : MrowkaQSet Q

namespace MrowkaQSet

variable {Q : Set (ℕ → Bool)}

/-- Equivalence between `MrowkaQSet Q` and `List Bool ⊕ ↥Q`. -/
def equivSum : MrowkaQSet Q ≃ List Bool ⊕ ↥Q where
  toFun
    | node s => Sum.inl s
    | tip q => Sum.inr q
  invFun
    | Sum.inl s => node s
    | Sum.inr q => tip q
  left_inv
    | node _ => rfl
    | tip _ => rfl
  right_inv
    | Sum.inl _ => rfl
    | Sum.inr _ => rfl

/-- Basic clopen compact neighbourhood of `tip q` in `MrowkaQSet Q` at tail index `k`. -/
def basicNbhd (q : ↥Q) (k : ℕ) : Set (MrowkaQSet Q) :=
  {tip q} ∪ {x : MrowkaQSet Q | ∃ n ≥ k, x = node (branchPrefix q.val n)}

lemma mem_basicNbhd_tip_iff (q q' : ↥Q) (k : ℕ) :
    tip q' ∈ basicNbhd q k ↔ q' = q := by
  simp only [basicNbhd, ge_iff_le, singleton_union, mem_insert_iff, tip.injEq, mem_ofPred_eq,
      reduceCtorEq, and_false, exists_const, or_false]

lemma mem_basicNbhd_node_iff (q : ↥Q) (k : ℕ) (s : List Bool) :
    node s ∈ basicNbhd q k ↔ ∃ n ≥ k, s = branchPrefix q.val n := by
  simp only [basicNbhd, ge_iff_le, singleton_union, mem_insert_iff, reduceCtorEq, mem_ofPred_eq,
      node.injEq, false_or]

lemma self_mem_basicNbhd (q : ↥Q) (k : ℕ) : tip q ∈ basicNbhd q k :=
  Or.inl rfl

lemma basicNbhd_anti (q : ↥Q) {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) :
    basicNbhd q k₂ ⊆ basicNbhd q k₁ := by
  rintro x (rfl | ⟨n, hn, rfl⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨n, h.trans hn, rfl⟩

lemma disjoint_basicNbhd_of_ne {q₁ q₂ : ↥Q} (hne : q₁ ≠ q₂) :
    ∃ N : ℕ, Disjoint (basicNbhd q₁ N) (basicNbhd q₂ N) := by
  have hval : q₁.val ≠ q₂.val := fun h ↦ hne (Subtype.ext h)
  have hex : ∃ i : ℕ, q₁.val i ≠ q₂.val i := by
    by_contra hall
    push Not at hall
    exact hval (funext hall)
  obtain ⟨i, hi⟩ := hex
  refine ⟨i + 1, disjoint_left.2 fun x hx₁ hx₂ ↦ ?_⟩
  cases x with
  | tip q' =>
    rw [mem_basicNbhd_tip_iff] at hx₁ hx₂
    exact hne (hx₁.symm.trans hx₂)
  | node s =>
    rw [mem_basicNbhd_node_iff] at hx₁ hx₂
    obtain ⟨n₁, hn₁, rfl⟩ := hx₁
    obtain ⟨n₂, _, hEq⟩ := hx₂
    have heq' := (branchPrefix_eq_iff _ _ _ _).1 hEq
    exact hi (heq'.2 i (Nat.lt_of_succ_le hn₁))

instance instTopologicalSpace : TopologicalSpace (MrowkaQSet Q) where
  IsOpen U := ∀ q : ↥Q, tip q ∈ U → ∃ k : ℕ, basicNbhd q k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV := fun q ⟨hqU, hqV⟩ ↦ by
    obtain ⟨k₁, hk₁⟩ := hU q hqU
    obtain ⟨k₂, hk₂⟩ := hV q hqV
    exact ⟨max k₁ k₂, subset_inter ((basicNbhd_anti q (le_max_left _ _)).trans hk₁)
      ((basicNbhd_anti q (le_max_right _ _)).trans hk₂)⟩
  isOpen_sUnion 𝒮 h𝒮 := fun q hq ↦ by
    obtain ⟨U, hU𝒮, hqU⟩ := mem_sUnion.1 hq
    obtain ⟨k, hk⟩ := h𝒮 U hU𝒮 q hqU
    exact ⟨k, hk.trans (subset_sUnion_of_mem hU𝒮)⟩

lemma isOpen_iff_forall_tip {U : Set (MrowkaQSet Q)} :
    IsOpen U ↔ ∀ q : ↥Q, tip q ∈ U → ∃ k : ℕ, basicNbhd q k ⊆ U := Iff.rfl

lemma isOpen_singleton_node (s : List Bool) : IsOpen ({node s} : Set (MrowkaQSet Q)) := by
  intro q hq
  simp only [mem_singleton_iff, reduceCtorEq] at hq

lemma isOpen_basicNbhd (q : ↥Q) (k : ℕ) : IsOpen (basicNbhd q k) := by
  intro q' hq'
  rw [mem_basicNbhd_tip_iff] at hq'
  subst hq'
  exact ⟨k, Subset.rfl⟩

lemma isClosed_basicNbhd (q : ↥Q) (k : ℕ) : IsClosed (basicNbhd q k) := by
  rw [← isOpen_compl_iff]
  intro q' hq'
  have hne : q' ≠ q := fun h ↦ hq' (h ▸ self_mem_basicNbhd q k)
  obtain ⟨N, hdisj⟩ := disjoint_basicNbhd_of_ne hne
  refine ⟨max N k, fun x hx hxmem ↦ ?_⟩
  have hx1 : x ∈ basicNbhd q' N := basicNbhd_anti q' (le_max_left N k) hx
  cases x with
  | tip q'' =>
    rw [mem_basicNbhd_tip_iff] at hxmem
    exact disjoint_left.1 hdisj hx1 (hxmem ▸ self_mem_basicNbhd q N)
  | node s =>
    rw [mem_basicNbhd_node_iff] at hx hxmem
    obtain ⟨n₁, hn₁, rfl⟩ := hx
    obtain ⟨n₂, _, hEq⟩ := hxmem
    have hlen : n₁ = n₂ := (branchPrefix_eq_iff _ _ _ _).1 hEq |>.1
    have h1 : node (branchPrefix q'.val n₁) ∈ basicNbhd q' N :=
      (mem_basicNbhd_node_iff q' N _).2 ⟨n₁, (le_max_left N k).trans hn₁, rfl⟩
    have h2 : node (branchPrefix q'.val n₁) ∈ basicNbhd q N :=
      (mem_basicNbhd_node_iff q N _).2 ⟨n₂, hlen ▸ (le_max_left N k).trans hn₁, hEq⟩
    exact disjoint_left.1 hdisj h1 h2

lemma isClopen_basicNbhd (q : ↥Q) (k : ℕ) : IsClopen (basicNbhd q k) :=
  ⟨isClosed_basicNbhd q k, isOpen_basicNbhd q k⟩

lemma isClopen_singleton_node (s : List Bool) : IsClopen ({node s} : Set (MrowkaQSet Q)) := by
  refine ⟨?_, isOpen_singleton_node s⟩
  rw [← isOpen_compl_iff]
  intro q _
  refine ⟨s.length + 1, fun x hx hxs ↦ ?_⟩
  rcases hxs with rfl
  rw [mem_basicNbhd_node_iff] at hx
  obtain ⟨n, hn, hEq⟩ := hx
  have hlen : s.length = n := by
    have := congrArg List.length hEq
    simpa only [branchPrefix_length] using this
  omega

lemma isCompact_basicNbhd (q : ↥Q) (k : ℕ) : IsCompact (basicNbhd q k) := by
  refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (self_mem_basicNbhd q k))
  obtain ⟨m, hm⟩ := (isOpen_iff_forall_tip.1 (hUo i₀)) q hi₀
  have hrem_cov : ∀ n : Fin m, ∃ j : ι,
      (k ≤ n.val → node (branchPrefix q.val n.val) ∈ U j) := fun n ↦ by
    by_cases hkn : k ≤ n.val
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (Or.inr ⟨n.val, hkn, rfl⟩))
      exact ⟨j, fun _ ↦ hj⟩
    · exact ⟨i₀, fun h ↦ (hkn h).elim⟩
  choose j hj using hrem_cov
  classical
  refine ⟨insert i₀ (Finset.univ.image j), fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨n, hkn, rfl⟩
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hnm : m ≤ n
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hm (Or.inr ⟨n, hnm, rfl⟩)⟩
    · have hlt : n < m := not_le.1 hnm
      exact mem_iUnion₂.2 ⟨j ⟨n, hlt⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem j (Finset.mem_univ _)),
        hj ⟨n, hlt⟩ hkn⟩

instance instT2Space : T2Space (MrowkaQSet Q) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | node s =>
    exact ⟨{node s}, ({node s})ᶜ, isOpen_singleton_node s,
      (isClopen_singleton_node s).isClosed.isOpen_compl, rfl, hxy.symm, disjoint_compl_right⟩
  | tip q =>
    cases y with
    | node s =>
      exact ⟨({node s})ᶜ, {node s}, (isClopen_singleton_node s).isClosed.isOpen_compl,
        isOpen_singleton_node s, hxy, rfl, disjoint_compl_left⟩
    | tip q' =>
      have hne : q ≠ q' := fun h ↦ hxy (congrArg tip h)
      obtain ⟨N, hdisj⟩ := disjoint_basicNbhd_of_ne hne
      exact ⟨basicNbhd q N, basicNbhd q' N, isOpen_basicNbhd q N, isOpen_basicNbhd q' N,
        self_mem_basicNbhd q N, self_mem_basicNbhd q' N, hdisj⟩

instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace (MrowkaQSet Q) where
  exists_compact_mem_nhds x := by
    cases x with
    | node s => exact ⟨{node s}, isCompact_singleton, (isOpen_singleton_node s).mem_nhds rfl⟩
    | tip q =>
      exact ⟨basicNbhd q 0, isCompact_basicNbhd q 0,
        (isOpen_basicNbhd q 0).mem_nhds (self_mem_basicNbhd q 0)⟩

instance instZeroDimensionalSpace : ZeroDimensionalSpace (MrowkaQSet Q) := by
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 ?_
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  cases x with
  | node s =>
    exact ⟨{node s}, isClopen_singleton_node s, rfl, singleton_subset_iff.2 hxU⟩
  | tip q =>
    obtain ⟨k, hk⟩ := hUo q hxU
    exact ⟨basicNbhd q k, isClopen_basicNbhd q k, self_mem_basicNbhd q k, hk⟩

instance instFirstCountableTopology : FirstCountableTopology (MrowkaQSet Q) where
  nhds_generated_countable x := by
    cases x with
    | node s =>
      have h1 : 𝓝 (node s : MrowkaQSet Q) = pure (node s) :=
        le_antisymm (le_pure_iff.2 ((isOpen_singleton_node s).mem_nhds rfl)) (pure_le_nhds _)
      rw [h1]
      infer_instance
    | tip q =>
      have hbasis : (𝓝 (tip q : MrowkaQSet Q)).HasBasis (fun _ : ℕ ↦ True) (basicNbhd q) := by
        refine ⟨fun s ↦ ?_⟩
        constructor
        · intro hs
          obtain ⟨U, hUs, hUo, hqU⟩ := mem_nhds_iff.1 hs
          obtain ⟨k, hk⟩ := hUo q hqU
          exact ⟨k, trivial, hk.trans hUs⟩
        · rintro ⟨k, -, hks⟩
          exact mem_of_superset ((isOpen_basicNbhd q k).mem_nhds (self_mem_basicNbhd q k)) hks
      exact hbasis.isCountablyGenerated

instance instSeparableSpace : SeparableSpace (MrowkaQSet Q) := by
  refine ⟨⟨range (node : List Bool → MrowkaQSet Q), countable_range _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  cases x with
  | node s => exact ⟨node s, hxU, ⟨s, rfl⟩⟩
  | tip q =>
    obtain ⟨k, hk⟩ := hUo q hxU
    exact ⟨node (branchPrefix q.val k), hk (Or.inr ⟨k, le_rfl, rfl⟩), ⟨_, rfl⟩⟩

instance instScatteredSpace : ScatteredSpace (MrowkaQSet Q) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hSne ↦ ?_
  by_cases hnode : ∃ s : List Bool, (node s : MrowkaQSet Q) ∈ S
  · obtain ⟨s, hsS⟩ := hnode
    refine ⟨node s, hsS, {node s}, (isOpen_singleton_node s).mem_nhds rfl, ?_⟩
    rintro x ⟨hx1, _⟩
    exact hx1
  · obtain ⟨x, hxS⟩ := hSne
    cases x with
    | node s => exact (hnode ⟨s, hxS⟩).elim
    | tip q =>
      refine ⟨tip q, hxS, basicNbhd q 0,
        (isOpen_basicNbhd q 0).mem_nhds (self_mem_basicNbhd q 0), ?_⟩
      rintro y ⟨hyNbhd, hyS⟩
      cases y with
      | node s => exact (hnode ⟨s, hyS⟩).elim
      | tip q' =>
        rw [mem_basicNbhd_tip_iff] at hyNbhd
        exact congrArg tip hyNbhd

/-- Under `MA(σ-centred) ∧ ¬CH`, `MrowkaQSet Q` is completely normal whenever `#Q ≤ ℵ₁`
(Heath–Silver normality lifted to all separated pairs via the countable-union separation lemma). -/
theorem completelyNormalSpace
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hQ : #Q ≤ Cardinal.aleph 1) :
    CompletelyNormalSpace (MrowkaQSet Q) := by
  classical
  have hcover : ∀ {A B : Set (MrowkaQSet Q)},
      Disjoint (closure A) B → Disjoint A (closure B) →
      ∃ U : ℕ → Set (MrowkaQSet Q),
        (∀ n, IsOpen (U n)) ∧ A ⊆ ⋃ n, U n ∧ ∀ n, Disjoint (closure (U n)) B := by
    intro A B hAB hBA
    let SA : Set (ℕ → Bool) := {r : ℕ → Bool | ∃ hr : r ∈ Q, (tip ⟨r, hr⟩ : MrowkaQSet Q) ∈ A}
    have hSAQ : SA ⊆ Q := fun _ ⟨hr, _⟩ ↦ hr
    obtain ⟨F, hFc, hSAeq⟩ := exists_fSigma_cantor_of_maSigmaCentred_not_ch hMA hnotCH hQ hSAQ
    have hchoose : ∀ q : ↥Q, ∃ k : ℕ, tip q ∈ A → Disjoint (basicNbhd q k) B := fun q ↦ by
      by_cases hqA : (tip q : MrowkaQSet Q) ∈ A
      · have hqNotB : (tip q : MrowkaQSet Q) ∉ closure B := disjoint_left.1 hBA hqA
        obtain ⟨k, hk⟩ := (isOpen_iff_forall_tip.1 isClosed_closure.isOpen_compl) q hqNotB
        refine ⟨k, fun _ ↦ disjoint_left.2 fun x hx hxB ↦ hk hx (subset_closure hxB)⟩
      · exact ⟨0, fun h ↦ (hqA h).elim⟩
    choose kQ hkQ using hchoose
    let U : ℕ → Set (MrowkaQSet Q) := fun
      | 0 => A ∩ range node
      | n + 1 => ⋃ q ∈ {q : ↥Q | tip q ∈ A ∧ q.val ∈ F n}, basicNbhd q (kQ q)
    refine ⟨U, ?_, ?_, ?_⟩
    · intro n
      cases n with
      | zero =>
        intro q ⟨_, ⟨s, hs⟩⟩
        exact absurd hs (by simp)
      | succ n =>
        exact isOpen_biUnion fun q _ ↦ isOpen_basicNbhd q (kQ q)
    · intro x hxA
      cases x with
      | node s =>
        exact mem_iUnion.2 ⟨0, hxA, ⟨s, rfl⟩⟩
      | tip q =>
        have hqSA : q.val ∈ SA := ⟨q.property, hxA⟩
        rw [hSAeq] at hqSA
        obtain ⟨n, hqn, _⟩ := mem_iUnion.1 hqSA
        exact mem_iUnion.2 ⟨n + 1, mem_iUnion₂.2 ⟨q, ⟨hxA, hqn⟩, self_mem_basicNbhd q (kQ q)⟩⟩
    · intro n
      cases n with
      | zero =>
        exact hAB.mono_left (closure_mono inter_subset_left)
      | succ n =>
        rw [disjoint_left]
        intro x hxcl hxB
        cases x with
        | node s =>
          have hmem : node s ∈ U (n + 1) := by
            obtain ⟨y, hy1, hy2⟩ := mem_closure_iff.1 hxcl {node s} (isOpen_singleton_node s) rfl
            exact hy1 ▸ hy2
          obtain ⟨q, ⟨hqA, _⟩, hqmem⟩ := mem_iUnion₂.1 hmem
          exact disjoint_left.1 (hkQ q hqA) hqmem hxB
        | tip q' =>
          have hq'NotF : q'.val ∉ F n := by
            intro hq'F
            have hq'SA : q'.val ∈ SA := by
              rw [hSAeq]
              exact mem_iUnion.2 ⟨n, hq'F, q'.property⟩
            obtain ⟨hr, hq'A⟩ := hq'SA
            have hq'eq : (⟨q'.val, hr⟩ : ↥Q) = q' := Subtype.ext rfl
            rw [hq'eq] at hq'A
            exact disjoint_left.1 hBA hq'A (subset_closure hxB)
          obtain ⟨m, hm⟩ := exists_cyl_branchPrefix_subset (hFc n).isOpen_compl hq'NotF
          obtain ⟨y, hy1, hy2⟩ :=
            mem_closure_iff.1 hxcl (basicNbhd q' m) (isOpen_basicNbhd q' m)
              (self_mem_basicNbhd q' m)
          obtain ⟨q, ⟨hqA, hqF⟩, hqmem⟩ := mem_iUnion₂.1 hy2
          cases y with
          | tip q'' =>
            rw [mem_basicNbhd_tip_iff] at hy1 hqmem
            have hqq' : q = q' := hqmem.symm.trans hy1
            exact hq'NotF (hqq' ▸ hqF)
          | node s =>
            rw [mem_basicNbhd_node_iff] at hy1 hqmem
            obtain ⟨j, hj, rfl⟩ := hy1
            obtain ⟨l, _, hEq⟩ := hqmem
            have hpref : branchPrefix q'.val m = branchPrefix q.val m :=
              branchPrefix_eq_of_le hEq hj
            have hqcyl : q.val ∈ cyl (branchPrefix q'.val m) := by
              rw [mem_cyl_branchPrefix_iff]
              exact (branchPrefix_eq_iff _ _ _ _).1 hpref.symm |>.2
            exact hm hqcyl hqF
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  obtain ⟨U, hUo, hAcov, hUB⟩ := hcover hAB hBA
  obtain ⟨V, hVo, hBcov, hVA⟩ := hcover hBA.symm hAB.symm
  exact separated_of_countable_open_covers hUo hVo hAcov hBcov hUB hVA

/-- Every compact subset of `MrowkaQSet Q` is contained in a finite union of basic neighbourhoods
`basicNbhd q 0` plus finitely many isolated points `node s`. -/
lemma isCompact_subset_finset_union {K : Set (MrowkaQSet Q)} (hK : IsCompact K) :
    ∃ (F : Finset ↥Q) (R : Finset (List Bool)),
      K ⊆ (⋃ q ∈ F, basicNbhd q 0) ∪ (node '' (R : Set (List Bool))) := by
  classical
  let cov : MrowkaQSet Q → Set (MrowkaQSet Q) := fun
    | node s => {node s}
    | tip q => basicNbhd q 0
  have hcov_open : ∀ x, IsOpen (cov x) := fun
    | node s => isOpen_singleton_node s
    | tip q => isOpen_basicNbhd q 0
  have hcov : K ⊆ ⋃ x : MrowkaQSet Q, cov x := fun x _ ↦
    mem_iUnion.2 ⟨x, by cases x <;> simp [cov, self_mem_basicNbhd]⟩
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover cov hcov_open hcov
  let F : Finset ↥Q := T.biUnion fun
    | node _ => ∅
    | tip q => {q}
  let R : Finset (List Bool) := T.biUnion fun
    | node s => {s}
    | tip _ => ∅
  refine ⟨F, R, fun x hxK ↦ ?_⟩
  obtain ⟨y, hyT, hxy⟩ := mem_iUnion₂.1 (hT hxK)
  cases y with
  | node s =>
    simp only [cov, mem_singleton_iff] at hxy
    subst hxy
    refine Or.inr ⟨s, ?_, rfl⟩
    exact Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨node s, hyT, Finset.mem_singleton_self s⟩)
  | tip q =>
    refine Or.inl (mem_iUnion₂.2 ⟨q, ?_, hxy⟩)
    exact Finset.mem_biUnion.2 ⟨tip q, hyT, Finset.mem_singleton_self q⟩

/-- `range tip` is a closed discrete subspace of `MrowkaQSet Q`. -/
lemma isClosed_range_tip : IsClosed (range (tip : ↥Q → MrowkaQSet Q)) := by
  rw [← isOpen_compl_iff]
  intro q hq
  exact (hq ⟨q, rfl⟩).elim

lemma discreteTopology_range_tip : DiscreteTopology (range (tip : ↥Q → MrowkaQSet Q)) := by
  refine discreteTopology_iff_forall_isOpen.2 fun S ↦ ?_
  have hEq : S = Subtype.val ⁻¹' (⋃ p ∈ S, basicNbhd (Classical.choose p.property) 0) := by
    ext p
    simp only [mem_preimage, mem_iUnion]
    constructor
    · intro hpS
      refine ⟨p, hpS, ?_⟩
      have hspec : tip (Classical.choose p.property) = p.val := Classical.choose_spec p.property
      exact Eq.subst (motive := fun x ↦ x ∈ basicNbhd (Classical.choose p.property) 0) hspec
        (self_mem_basicNbhd (Classical.choose p.property) 0)
    · rintro ⟨p', hp'S, hp'⟩
      obtain ⟨q, hq⟩ := p.property
      have hspec : tip (Classical.choose p'.property) = p'.val :=
        Classical.choose_spec p'.property
      rw [← hq, mem_basicNbhd_tip_iff] at hp'
      have hval : p.val = p'.val := by rw [← hq, hp', hspec]
      exact Subtype.ext hval ▸ hp'S
  rw [hEq]
  exact (isOpen_biUnion fun p _ ↦ isOpen_basicNbhd _ 0).preimage continuous_subtypeVal

theorem not_hereditarilySeparableSpace (hQ : ¬Q.Countable) :
    ¬HereditarilySeparableSpace (MrowkaQSet Q) := by
  intro hHS
  have : SeparableSpace (range (tip : ↥Q → MrowkaQSet Q)) := hHS.out _
  have : DiscreteTopology (range (tip : ↥Q → MrowkaQSet Q)) := discreteTopology_range_tip
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense (range (tip : ↥Q → MrowkaQSet Q))
  have hDall : D = Set.univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨y, hy1, hy2⟩ :=
      hDdense.inter_open_nonempty {p} (isOpen_discrete {p}) ⟨p, rfl⟩
    exact hy1 ▸ hy2
  have hcnt : Countable (range (tip : ↥Q → MrowkaQSet Q)) :=
    countable_univ_iff.1 (hDall ▸ hDcnt)
  have hQcnt : Countable ↥Q :=
    Function.Injective.countable (f := fun q : ↥Q ↦
      (⟨tip q, ⟨q, rfl⟩⟩ : range (tip : ↥Q → MrowkaQSet Q)))
      (fun _ _ h ↦ tip.inj (congrArg Subtype.val h))
  exact hQ (countable_coe_iff.1 hQcnt)

theorem not_paracompactSpace (hQ : ¬Q.Countable) : ¬ParacompactSpace (MrowkaQSet Q) := by
  intro _
  have hcnt : (range (tip : ↥Q → MrowkaQSet Q)).Countable :=
    countable_of_closed_discrete_of_separable_paracompact isClosed_range_tip
      discreteTopology_range_tip
  have : Countable (range (tip : ↥Q → MrowkaQSet Q)) := hcnt.to_subtype
  have hQcnt : Countable ↥Q :=
    Function.Injective.countable (f := fun q : ↥Q ↦
      (⟨tip q, ⟨q, rfl⟩⟩ : range (tip : ↥Q → MrowkaQSet Q)))
      (fun _ _ h ↦ tip.inj (congrArg Subtype.val h))
  exact hQ (countable_coe_iff.1 hQcnt)

/-- Under `MA(σ-centred) ∧ ¬CH`, `OnePoint (MrowkaQSet Q)` is Fréchet–Urysohn whenever `#Q ≤ ℵ₁`
(using `𝔭 = 𝔠 > ℵ₁` at the point at infinity). -/
theorem frechetUrysohnSpace_onePoint
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hQ : #Q ≤ Cardinal.aleph 1) :
    FrechetUrysohnSpace (OnePoint (MrowkaQSet Q)) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | coe y =>
    have h1 : y ∈ closure (((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ⁻¹' A) := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image, mem_preimage]
      refine mem_closure_iff.2 fun U hUo hyU ↦ ?_
      have hUopen : IsOpen (((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ''
          (((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ⁻¹' U)) :=
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (hUo.preimage OnePoint.continuous_coe)
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hx _ hUopen ⟨y, hyU, rfl⟩
      rcases hz1 with ⟨w, hwU, rfl⟩
      exact ⟨(w : OnePoint (MrowkaQSet Q)), hwU, ⟨w, hz2, rfl⟩⟩
    obtain ⟨u, hu, huy⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨fun n ↦ (u n : OnePoint (MrowkaQSet Q)), hu,
      (OnePoint.continuous_coe.tendsto y).comp huy⟩
  | infty =>
    by_cases hinfA : (∞ : OnePoint (MrowkaQSet Q)) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set (MrowkaQSet Q) := ((↑) : MrowkaQSet Q → OnePoint (MrowkaQSet Q)) ⁻¹' A
    have hB_not_compact : ∀ K : Set (MrowkaQSet Q), IsClosed K → IsCompact K → ∃ a ∈ B, a ∉ K := by
      intro K hKc hKk
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint (MrowkaQSet Q))) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hx _ hnhd
      rcases hz1 with ⟨a, haK, rfl⟩ | rfl
      · exact ⟨a, hz2, haK⟩
      · exact (hinfA hz2).elim
    let SQ : Set ↥Q := {q : ↥Q | tip q ∈ B}
    by_cases hSQinf : SQ.Infinite
    · have : Infinite SQ := hSQinf.to_subtype
      let f : ℕ → ↥Q := fun n ↦ (Infinite.natEmbedding SQ n).val
      have hfinj : Injective f := Subtype.val_injective.comp (Infinite.natEmbedding SQ).injective
      have hfrange : ∀ n, f n ∈ SQ := fun n ↦ (Infinite.natEmbedding SQ n).property
      refine ⟨fun n ↦ ((tip (f n) : MrowkaQSet Q) : OnePoint (MrowkaQSet Q)),
        fun n ↦ hfrange n, OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      obtain ⟨F, R, hKsub⟩ := isCompact_subset_finset_union hK.2
      have hbad : {n : ℕ | tip (f n) ∈ K}.Finite := by
        refine (F.finite_toSet.preimage hfinj.injOn).subset fun n hn ↦ ?_
        rcases hKsub hn with hF | ⟨s, _, hs⟩
        · obtain ⟨q, hqF, hqmem⟩ := mem_iUnion₂.1 hF
          rw [mem_basicNbhd_tip_iff] at hqmem
          exact Finset.mem_coe.2 (hqmem ▸ hqF)
        · exact absurd hs (by simp)
      refine Filter.eventually_atTop.2 ?_
      obtain ⟨N, hN⟩ := hbad.bddAbove
      refine ⟨N + 1, fun n hn ↦ Or.inl ⟨tip (f n), fun hmem ↦ ?_, rfl⟩⟩
      have hle : n ≤ N := hN hmem
      omega
    · have hSQfin : SQ.Finite := not_infinite.1 hSQinf
      let E : Set (List Bool) := {s : List Bool | node s ∈ B}
      let branch : ↥Q → Set (List Bool) := fun q ↦ range (branchPrefix q.val)
      have hE_diff_inf : ∀ F : Finset ↥Q, (E \ ⋃ q ∈ F, branch q).Infinite := by
        intro F
        by_contra hfin
        have hfin' : (E \ ⋃ q ∈ F, branch q).Finite := not_infinite.1 hfin
        let K : Set (MrowkaQSet Q) :=
          (⋃ q ∈ F ∪ hSQfin.toFinset, basicNbhd q 0) ∪ (node '' (E \ ⋃ q ∈ F, branch q))
        have hKc : IsClosed K := by
          refine (isClosed_biUnion_finset fun q _ ↦ isClosed_basicNbhd q 0).union ?_
          exact (hfin'.image node).isClosed
        have hKk : IsCompact K := by
          refine (Finset.isCompact_biUnion _ fun q _ ↦ isCompact_basicNbhd q 0).union ?_
          exact (hfin'.image node).isCompact
        obtain ⟨a, haB, haNotK⟩ := hB_not_compact K hKc hKk
        cases a with
        | tip q =>
          have hqSQ : q ∈ hSQfin.toFinset := hSQfin.mem_toFinset.2 haB
          exact haNotK (Or.inl (mem_iUnion₂.2 ⟨q, Finset.mem_union_right _ hqSQ,
            self_mem_basicNbhd q 0⟩))
        | node s =>
          by_cases hsBr : s ∈ ⋃ q ∈ F, branch q
          · obtain ⟨q, hqF, n, rfl⟩ := mem_iUnion₂.1 hsBr
            exact haNotK (Or.inl (mem_iUnion₂.2 ⟨q, Finset.mem_union_left _ hqF,
              Or.inr ⟨n, Nat.zero_le n, rfl⟩⟩))
          · exact haNotK (Or.inr ⟨s, ⟨haB, hsBr⟩, rfl⟩)
      have : Infinite (List Bool) := Infinite.of_injective (fun n : ℕ ↦ List.replicate n false)
        (fun n m h ↦ by simpa using congrArg List.length h)
      have hListCard : #(List Bool) = #ℕ := by
        rw [Cardinal.mk_nat]
        exact le_antisymm (Cardinal.mk_le_aleph0 (α := List Bool))
          (Cardinal.aleph0_le_mk (List Bool))
      let e : List Bool ≃ ℕ := Classical.choice (Cardinal.eq.1 hListCard)
      let ℱ : Set (Set ℕ) := insert (e '' E) (range (fun q : ↥Q ↦ e '' (E \ branch q)))
      have hSFIP : CardinalCharacteristics.HasSFIP ℱ := by
        intro G hG
        let F : Finset ↥Q := G.biUnion fun X ↦
          if h : ∃ q : ↥Q, e '' (E \ branch q) = X then {Classical.choose h} else ∅
        have hsub : e '' (E \ ⋃ q ∈ F, branch q) ⊆ ⋂ X ∈ G, X := by
          rintro _ ⟨s, ⟨hsE, hsNot⟩, rfl⟩
          refine mem_iInter₂.2 fun X hXG ↦ ?_
          rcases hG hXG with rfl | ⟨q, rfl⟩
          · exact ⟨s, hsE, rfl⟩
          · have hex : ∃ q' : ↥Q, e '' (E \ branch q') = e '' (E \ branch q) := ⟨q, rfl⟩
            let q' : ↥Q := Classical.choose hex
            have hq'eq : e '' (E \ branch q') = e '' (E \ branch q) := Classical.choose_spec hex
            have hq'F : q' ∈ F := Finset.mem_biUnion.2 ⟨e '' (E \ branch q), hXG, by
              rw [dite_eq_left_of_eq_true (eq_true hex)]; exact Finset.mem_singleton_self q'⟩
            have hsNot' : s ∉ branch q' := fun h ↦ hsNot (mem_iUnion₂.2 ⟨q', hq'F, h⟩)
            dsimp only
            rw [← hq'eq]
            exact ⟨s, ⟨hsE, hsNot'⟩, rfl⟩
        exact ((hE_diff_inf F).image e.injective.injOn).mono hsub
      have hcard_lt : #ℱ < CardinalCharacteristics.pseudoIntersectionNumber := by
        rw [SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hMA]
        have hlt : Cardinal.aleph 1 < 𝔠 :=
          lt_of_le_of_ne Cardinal.aleph_one_le_continuum hnotCH.symm
        have hℱ_le : #ℱ ≤ Cardinal.aleph 1 := by
          have h1 : #ℱ ≤ 1 + #(range (fun q : ↥Q ↦ e '' (E \ branch q))) := by
            have h := Cardinal.mk_union_le ({e '' E} : Set (Set ℕ))
              (range (fun q : ↥Q ↦ e '' (E \ branch q)))
            simpa only [ge_iff_le, singleton_union, mk_fintype, Fintype.card_unique,
                Nat.cast_one] using h
          have h2 : #(range (fun q : ↥Q ↦ e '' (E \ branch q))) ≤ Cardinal.aleph 1 :=
            Cardinal.mk_range_le.trans hQ
          have h3 : (1 : Cardinal.{0}) ≤ Cardinal.aleph 1 :=
            Cardinal.one_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le
          exact h1.trans (Cardinal.add_le_of_le Cardinal.aleph0_lt_aleph_one.le h3 h2)
        exact hℱ_le.trans_lt hlt
      have hPI : CardinalCharacteristics.HasPseudoIntersection ℱ := by
        by_contra hno
        exact not_lt_of_ge (CardinalCharacteristics.pseudoIntersectionNumber_le_of_witness
          hSFIP hno) hcard_lt
      obtain ⟨P, hPinf, hPsub⟩ := hPI
      have hPEfin : (P \ (e '' E)).Finite := hPsub (e '' E) (mem_insert _ _)
      let P' : Set ℕ := P ∩ (e '' E)
      have hP'inf : P'.Infinite := by
        intro hfin
        have hPeq : P = P' ∪ (P \ (e '' E)) := (inter_union_sdiff P (e '' E)).symm
        exact hPinf (hPeq ▸ hfin.union hPEfin)
      have : Infinite P' := hP'inf.to_subtype
      let g : ℕ → ℕ := fun n ↦ (Infinite.natEmbedding P' n).val
      have hginj : Injective g := Subtype.val_injective.comp (Infinite.natEmbedding P').injective
      have hgrange : ∀ n, g n ∈ P' := fun n ↦ (Infinite.natEmbedding P' n).property
      refine ⟨fun n ↦ ((node (e.symm (g n)) : MrowkaQSet Q) : OnePoint (MrowkaQSet Q)),
        fun n ↦ ?_, OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      · have hgE : g n ∈ e '' E := (hgrange n).2
        obtain ⟨s, hsE, hsg⟩ := hgE
        have hsA : ((node s : MrowkaQSet Q) : OnePoint (MrowkaQSet Q)) ∈ A := hsE
        simpa only [← hsg, Equiv.symm_apply_apply] using hsA
      · obtain ⟨F, R, hKsub⟩ := isCompact_subset_finset_union hK.2
        have hbad : {n : ℕ | node (e.symm (g n)) ∈ K}.Finite := by
          have hRfin : {n : ℕ | e.symm (g n) ∈ R}.Finite := by
            have hinj' : Injective (fun n ↦ e.symm (g n)) := e.symm.injective.comp hginj
            exact R.finite_toSet.preimage hinj'.injOn
          have hFfin : ∀ q ∈ F, {n : ℕ | e.symm (g n) ∈ branch q}.Finite := fun q _ ↦ by
            have hPfin : (P \ (e '' (E \ branch q))).Finite :=
              hPsub _ (mem_insert_of_mem _ ⟨q, rfl⟩)
            refine (hPfin.preimage hginj.injOn).subset fun n hn ↦ ?_
            refine ⟨(hgrange n).1, ?_⟩
            rintro ⟨s, ⟨_, hsNot⟩, hsg⟩
            have hseq : s = e.symm (g n) := by simp only [← hsg, Equiv.symm_apply_apply]
            exact hsNot (hseq ▸ hn)
          refine (hRfin.union (F.finite_toSet.biUnion hFfin)).subset fun n hn ↦ ?_
          rcases hKsub hn with hF | ⟨s, hsR, hsEq⟩
          · obtain ⟨q, hqF, hqmem⟩ := mem_iUnion₂.1 hF
            rw [mem_basicNbhd_node_iff] at hqmem
            obtain ⟨k, _, hkEq⟩ := hqmem
            exact Or.inr (mem_iUnion₂.2 ⟨q, Finset.mem_coe.2 hqF, ⟨k, hkEq.symm⟩⟩)
          · exact Or.inl (by change e.symm (g n) ∈ R; rw [← node.inj hsEq]; exact hsR)
        refine Filter.eventually_atTop.2 ?_
        obtain ⟨N, hN⟩ := hbad.bddAbove
        refine ⟨N + 1, fun n hn ↦ Or.inl ⟨node (e.symm (g n)), fun hmem ↦ ?_, rfl⟩⟩
        have hle : n ≤ N := hN hmem
        omega

end MrowkaQSet

end TopologyByExample.MrowkaQSetConstruction

/-! ## Section 4: `TopologyByExample.MrowkaQSetCompact.Space` (Bucket 03 Row 5) -/

namespace TopologyByExample.MrowkaQSetCompact

open TopologyByExample.MrowkaQSetConstruction

/-- The one-point compactification `α(Ψ(A_Q))` of the Mrówka–Cantor-tree space on a `Q`-set
`cantorQ ⊆ (ℕ → Bool)` of cardinality `ℵ₁`, under `MA(σ-centred) ∧ ¬CH`. -/
def Space (_hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (_hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : Type :=
  OnePoint (MrowkaQSet cantorQ)

variable {hMA : SetTheory.MartinsAxiomSigmaCentredFull}
  {hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1}

instance instTopologicalSpace : TopologicalSpace (Space hMA hNCH) :=
  inferInstanceAs (TopologicalSpace (OnePoint (MrowkaQSet cantorQ)))

instance instCompactSpace : CompactSpace (Space hMA hNCH) :=
  inferInstanceAs (CompactSpace (OnePoint (MrowkaQSet cantorQ)))

instance instT2Space : T2Space (Space hMA hNCH) :=
  t2Space_onePoint (X := MrowkaQSet cantorQ)

instance instSeparableSpace : SeparableSpace (Space hMA hNCH) :=
  inferInstanceAs (SeparableSpace (OnePoint (MrowkaQSet cantorQ)))

instance instScatteredSpace : ScatteredSpace (Space hMA hNCH) :=
  scatteredSpace_onePoint_iff.2 (MrowkaQSet.instScatteredSpace (Q := cantorQ))

instance instZeroDimensionalSpace : ZeroDimensionalSpace (Space hMA hNCH) :=
  zeroDimensionalSpace_onePoint (X := MrowkaQSet cantorQ)

instance instCompletelyNormalSpace : CompletelyNormalSpace (Space hMA hNCH) := by
  have : CompletelyNormalSpace (MrowkaQSet cantorQ) :=
    MrowkaQSet.completelyNormalSpace hMA hNCH cantorQ_card.le
  exact completelyNormalSpace_onePoint_of_locallyCompact_t2 (X := MrowkaQSet cantorQ)

instance instFrechetUrysohnSpace : FrechetUrysohnSpace (Space hMA hNCH) :=
  MrowkaQSet.frechetUrysohnSpace_onePoint hMA hNCH cantorQ_card.le

theorem nonempty : Nonempty (Space hMA hNCH) :=
  ⟨(∞ : OnePoint (MrowkaQSet cantorQ))⟩

theorem nontrivial : Nontrivial (Space hMA hNCH) :=
  ⟨(∞ : OnePoint (MrowkaQSet cantorQ)),
    ((MrowkaQSet.node [] : MrowkaQSet cantorQ) : OnePoint (MrowkaQSet cantorQ)),
    (OnePoint.coe_ne_infty _).symm⟩

theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hMA hNCH) := by
  change #(OnePoint (MrowkaQSet cantorQ)) ≤ 𝔠
  rw [CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff]
  rw [Cardinal.mk_congr (MrowkaQSet.equivSum (Q := cantorQ)), Cardinal.mk_sum]
  have h1 : #(List Bool) ≤ 𝔠 :=
    (Cardinal.mk_le_aleph0 (α := List Bool)).trans Cardinal.aleph0_lt_continuum.le
  have h2 : #cantorQ ≤ 𝔠 := cantorQ_card.le.trans Cardinal.aleph_one_le_continuum
  simpa only [lift_eq_id, mk_eq_aleph0, id_eq,
      ge_iff_le] using Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le h1 h2

instance instWeightAtMostContinuum : WeightAtMostContinuum (Space hMA hNCH) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum (hMA := hMA) (hNCH := hNCH))

theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space hMA hNCH) := by
  intro hHS
  exact MrowkaQSet.not_hereditarilySeparableSpace cantorQ_uncountable
    (CompactHausdorff.onePoint_hereditarilySeparable_iff.1 hHS)

theorem not_firstCountableTopology : ¬FirstCountableTopology (Space hMA hNCH) := by
  intro _
  have : Countable (OnePoint (MrowkaQSet cantorQ)) :=
    CompactHausdorff.compact_t2_scattered_firstCountable_countable (X := Space hMA hNCH)
  have hQcnt : Countable ↥cantorQ :=
    Function.Injective.countable
      (f := fun q : ↥cantorQ ↦
        (OnePoint.some (MrowkaQSet.tip q) : OnePoint (MrowkaQSet cantorQ)))
      (OnePoint.coe_injective.comp fun _ _ h ↦ MrowkaQSet.tip.inj h)
  exact cantorQ_uncountable (countable_coe_iff.1 hQcnt)

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (Space hMA hNCH) := fun _ ↦
  not_firstCountableTopology (hMA := hMA) (hNCH := hNCH)
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hMA hNCH) := by
  intro hHP
  have : ParacompactSpace (range ((↑) : MrowkaQSet cantorQ → OnePoint (MrowkaQSet cantorQ))) :=
    hHP.out _
  have hhomeo : MrowkaQSet cantorQ ≃ₜ
      range ((↑) : MrowkaQSet cantorQ → OnePoint (MrowkaQSet cantorQ)) :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph
  exact MrowkaQSet.not_paracompactSpace cantorQ_uncountable
    ((Homeomorph.paracompactSpace_iff hhomeo).2 inferInstance)

end TopologyByExample.MrowkaQSetCompact
