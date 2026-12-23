/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.W.Cardinal
public import TopologyByExample.Operators.LayeredPairs
public import TopologyByExample.Spaces.LayeredSpaces
import TopologyByExample.Spaces.PairedCantorAbsolute

/-!
# Existence of layered pairings

Let `X` be a regular Hausdorff space without isolated points that has cardinality `2 ^ 𝔠` and weight
at most the continuum. We assume that any two injective sequences in `X` have limits outside a given
set of fewer than `2 ^ 𝔠` points along one free ultrafilter. Let `P` be a set with at most `2 ^ 𝔠`
elements. By transfinite recursion we choose an involution of `X` and a function from `X` to `P`
that form a layered pairing. We can prescribe that the points of a small set are fixed and lie in a
given layer.

The assumption holds for compact extremally disconnected Hausdorff spaces without isolated points
and of weight at most the continuum, and for the remainder of `ℕ` in its Stone–Čech
compactification.

If `P` is countable, then every subset of `X` with at most `𝔠` points lies in a subset with at most
`𝔠` points on which the restrictions again form a layered pairing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace Cardinal

namespace TopologyByExample

/-! ### Closing off under operations on sequences -/

/-- The branching of the trees that code the generated points. -/
private def arity (I D : Type) : I ⊕ D → Type
  | .inl _ => ℕ
  | .inr _ => Empty

/-- The points coded by the trees. -/
private def eval {X I : Type} {D : Set X} (T : I → (ℕ → X) → X) : WType (arity I D) → X
  | ⟨.inr d, _⟩ => d
  | ⟨.inl i, t⟩ => T i fun n ↦ eval T (t n)

/-- A set with at most `𝔠` points lies in such a set that is closed under given operations on
sequences, if there are at most `𝔠` operations. -/
theorem exists_closed_under_operations {X I : Type} (T : I → (ℕ → X) → X) (hI : #I ≤ 𝔠)
    {D : Set X} (hD : #D ≤ 𝔠) :
    ∃ B, D ⊆ B ∧ #B ≤ 𝔠 ∧ ∀ i e, (∀ n, e n ∈ B) → T i e ∈ B := by
  refine ⟨range (eval (D := D) T), fun d hd ↦ ⟨⟨.inr ⟨d, hd⟩, Empty.elim⟩, rfl⟩,
    mk_range_le.trans ?_, fun i e he ↦ ?_⟩
  · apply WType.cardinalMk_le_of_le
    refine (Cardinal.sum_le_sum _ (fun _ : I ⊕ D ↦ 𝔠) ?_).trans ?_
    · rintro (i | d)
      · exact (show 𝔠 ^ #ℕ ≤ 𝔠 by rw [mk_nat, continuum_power_aleph0])
      · simpa [arity] using one_le_aleph0.trans aleph0_le_continuum
    · simp only [Cardinal.sum_const, lift_id, mk_sum]
      exact mul_le_of_le aleph0_le_continuum (add_le_of_le aleph0_le_continuum hI hD) le_rfl
  · choose t ht using he
    exact ⟨⟨.inl i, t⟩, congrArg (T i) (funext ht)⟩

namespace LayeredPairing

open LayerBases

/-! ### Restriction to small subspaces -/

section Small

variable {X P : Type} [TopologicalSpace X]

/-- Every set with at most `𝔠` points lies in such a set on which the layered pairing induces a
layered pairing. -/
theorem exists_small (R : LayeredPairing X P) [Countable P] (hw : WeightAtMostContinuum X)
    {D : Set X} (hD : #D ≤ 𝔠) (hn : D.Nonempty) :
    ∃ B, D ⊆ B ∧ #B ≤ 𝔠 ∧ ∃ S : LayeredPairing B P, ∀ x : B,
      (S.partner x).val = R.partner x ∧ S.level x = R.level x := by
  classical
  obtain ⟨W, hW, hWc⟩ := hw.out
  have key1 (p : P) (e : ℕ → X) : ∃ z, Function.Injective (fun n ↦ e (3 * n)) →
      Function.Injective (fun n ↦ e (3 * n + 1)) → ∃ u : Ultrafilter ℕ,
        (u : Filter ℕ) ≤ cofinite ∧ z ∉ range (fun n ↦ e (3 * n + 2)) ∧ R.level z = p ∧
          R.level (R.partner z) = p ∧ Tendsto (fun n ↦ e (3 * n)) u (𝓝 z) ∧
          Tendsto (fun n ↦ e (3 * n + 1)) u (𝓝 (R.partner z)) := by
    by_cases h : Function.Injective (fun n ↦ e (3 * n)) ∧ Function.Injective fun n ↦ e (3 * n + 1)
    · obtain ⟨u, hu, z, hz⟩ := R.exists_limit _ _ h.1 h.2 p
        (range fun n ↦ e (3 * n + 2)) (countable_range _)
      exact ⟨z, fun _ _ ↦ ⟨u, hu, hz⟩⟩
    · exact ⟨e 0, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
  have key2 (i : (W × W) × P × P) (e : ℕ → X) : ∃ z, i.1.1.val.Nonempty → i.1.2.val.Nonempty →
      z ∉ range e ∧ z ∈ i.1.1.val ∧ R.partner z ∈ i.1.2.val ∧ R.level z = i.2.1 ∧
        R.level (R.partner z) = i.2.2 := by
    by_cases h : i.1.1.val.Nonempty ∧ i.1.2.val.Nonempty
    · obtain ⟨z, hz⟩ := R.exists_pair _ _ (hW.isOpen i.1.1.property) (hW.isOpen i.1.2.property)
        h.1 h.2 i.2.1 i.2.2 _ (countable_range e)
      exact ⟨z, fun _ _ ↦ hz⟩
    · exact ⟨e 0, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
  choose T₁ hT₁ using key1
  choose T₂ hT₂ using key2
  obtain ⟨B, hDB, hB, hT⟩ := exists_closed_under_operations
    (Sum.elim (fun (_ : Unit) e ↦ R.partner (e 0)) (Sum.elim T₁ T₂)) (by
      have hP : #P ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
      have h1 : (1 : Cardinal) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
      have hadd {a b : Cardinal} (ha : a ≤ 𝔠) (hb : b ≤ 𝔠) : a + b ≤ 𝔠 :=
        add_le_of_le aleph0_le_continuum ha hb
      have hmul {a b : Cardinal} (ha : a ≤ 𝔠) (hb : b ≤ 𝔠) : a * b ≤ 𝔠 :=
        mul_le_of_le aleph0_le_continuum ha hb
      simp only [mk_sum, mk_prod, lift_id, mk_fintype, Fintype.card_unit, Nat.cast_one]
      exact hadd h1 (hadd hP (hmul (hmul hWc hWc) (hmul hP hP)))) hD
  obtain ⟨d, hd⟩ := hn
  have hσ (x : B) : R.partner x ∈ B := hT (.inl ()) (fun _ ↦ x) fun _ ↦ x.property
  -- A countable subset is contained in the range of a sequence.
  have hseq (E : Set B) (hE : E.Countable) : ∃ e : ℕ → B, E ⊆ range e := by
    obtain ⟨e, he⟩ := (hE.insert ⟨d, hDB hd⟩).exists_eq_range (insert_nonempty _ _)
    exact ⟨e, he ▸ subset_insert _ _⟩
  refine ⟨B, hDB, hB, ⟨fun x ↦ ⟨R.partner x, hσ x⟩, fun x ↦ Subtype.ext (R.partner_partner x),
    fun x ↦ R.level x, fun a b ha hb p E hE ↦ ?_, fun U V hU hV hUn hVn p q E hE ↦ ?_⟩,
    fun x ↦ ⟨rfl, rfl⟩⟩
  · obtain ⟨c, hc⟩ := hseq E hE
    let e (n : ℕ) : B := if n % 3 = 0 then a (n / 3) else if n % 3 = 1 then b (n / 3) else c (n / 3)
    have h0 (n : ℕ) : e (3 * n) = a n := by simp [e]
    have h1 (n : ℕ) : e (3 * n + 1) = b n := by simp [e, Nat.add_mod, Nat.add_div]
    have h2 (n : ℕ) : e (3 * n + 2) = c n := by simp [e, Nat.add_mod, Nat.add_div]
    have hz := hT (.inr (.inl p)) (fun n ↦ (e n).val) fun n ↦ (e n).property
    obtain ⟨u, hu, hzc, hp, hp', ha', hb'⟩ := hT₁ p (fun n ↦ (e n).val)
      (by simp only [h0]; exact Subtype.val_injective.comp ha)
      (by simp only [h1]; exact Subtype.val_injective.comp hb)
    simp only [h0, h1, h2] at hzc ha' hb'
    refine ⟨u, hu, ⟨_, hz⟩, fun h ↦ ?_, hp, hp', tendsto_subtype_rng.2 ha',
      tendsto_subtype_rng.2 hb'⟩
    obtain ⟨n, hn⟩ := hc h
    exact hzc ⟨n, congrArg Subtype.val hn⟩
  · obtain ⟨c, hc⟩ := hseq E hE
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨x, hx⟩ := hUn
    obtain ⟨y, hy⟩ := hVn
    obtain ⟨U', hU', hxU, hUU⟩ := hW.exists_subset_of_mem_open hx hUo
    obtain ⟨V', hV', hyV, hVV⟩ := hW.exists_subset_of_mem_open hy hVo
    let i : (W × W) × P × P := ((⟨U', hU'⟩, ⟨V', hV'⟩), p, q)
    have hz := hT (.inr (.inr i)) (fun n ↦ (c n).val) fun n ↦ (c n).property
    obtain ⟨h1, h2, h3, h4, h5⟩ := hT₂ i (fun n ↦ (c n).val) ⟨_, hxU⟩ ⟨_, hyV⟩
    refine ⟨⟨_, hz⟩, fun h ↦ ?_, hUU h2, hVV h3, h4, h5⟩
    obtain ⟨n, hn⟩ := hc h
    exact h1 ⟨n, congrArg Subtype.val hn⟩

end Small

/-- A layered pairing as one of the whole space as a subset of itself. -/
def onUniv {X P : Type} [TopologicalSpace X] (R : LayeredPairing X P) :
    LayeredPairing (univ : Set X) P where
  partner x := ⟨R.partner x, trivial⟩
  partner_partner x := Subtype.ext (R.partner_partner x)
  level x := R.level x
  exists_limit a b ha hb p D hD := by
    obtain ⟨u, hu, z, hz, h1, h2, h3, h4⟩ := R.exists_limit _ _ (Subtype.val_injective.comp ha)
      (Subtype.val_injective.comp hb) p _ (hD.image Subtype.val)
    exact ⟨u, hu, ⟨z, trivial⟩, fun h ↦ hz ⟨_, h, rfl⟩, h1, h2, tendsto_subtype_rng.2 h3,
      tendsto_subtype_rng.2 h4⟩
  exists_pair U V hU hV hUn hVn p q D hD := by
    obtain ⟨U, hUo, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨z, hz, h⟩ := R.exists_pair U V hUo hVo (hUn.image _ |>.mono (image_preimage_subset _ _))
      (hVn.image _ |>.mono (image_preimage_subset _ _)) p q _ (hD.image Subtype.val)
    exact ⟨⟨z, trivial⟩, fun h ↦ hz ⟨_, h, rfl⟩, h⟩

/-! ### The recursion -/

section Recursion

/-- The spaces for which we construct layered pairings. -/
class PairGround (X : Type) [TopologicalSpace X] : Prop extends T2Space X, RegularSpace X,
    PerfectSpace X where
  /-- There is a point. -/
  nonempty : Nonempty X
  /-- The cardinality is `2 ^ 𝔠`. -/
  mk_eq : #X = 2 ^ 𝔠
  /-- The weight is at most the continuum. -/
  weight : WeightAtMostContinuum X
  /-- The space is not countably tight. -/
  not_tight : ¬CountablyTightSpace X
  /-- Two injective sequences have limits outside a given small set along one free ultrafilter. -/
  exists_limits : ∀ a b : ℕ → X, Function.Injective a → Function.Injective b → ∀ F : Set X,
    #F < 2 ^ 𝔠 → ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧ ∃ z w,
      Tendsto a u (𝓝 z) ∧ Tendsto b u (𝓝 w) ∧ z ∉ F ∧ w ∉ F

variable {X : Type} [TopologicalSpace X] [PairGround X]

/-- There is a layered pairing for which the points of a given small set are fixed and lie in a
given layer. -/
theorem exists_layeredPairing {P : Type} (hP : #P ≤ 2 ^ 𝔠) (o : P) {A : Set X}
    (hA : #A < 2 ^ 𝔠) :
    ∃ R : LayeredPairing X P, ∀ x ∈ A, R.partner x = x ∧ R.level x = o := by
  classical
  have h0 : ℵ₀ ≤ 2 ^ 𝔠 := aleph0_le_continuum.trans (cantor _).le
  have hc : 𝔠 ≤ 2 ^ 𝔠 := (cantor _).le
  have hXc : #X ≤ 2 ^ 𝔠 := PairGround.mk_eq.le
  obtain ⟨W, hW, hWc⟩ := (PairGround.weight (X := X)).out
  have hlim := PairGround.exists_limits (X := X)
  have hpt (U : Set X) (hU : IsOpen U) (hn : U.Nonempty) (F : Set X) (hF : #F < 2 ^ 𝔠) :
      ∃ z ∈ U, z ∉ F := by
    obtain ⟨x, hx⟩ := hn
    obtain ⟨N, hN, hNc, hNU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    obtain ⟨a, ha, haN⟩ := exists_injective_mem hN
    obtain ⟨u, -, z, -, hz, -, h, -⟩ := hlim a a ha ha F hF
    exact ⟨z, hNU (hNc.mem_of_tendsto hz (.of_forall haN)), h⟩
  -- The requests and the pairs that satisfy them.
  let J := {c : (ℕ → X) × (ℕ → X) // Function.Injective c.1 ∧ Function.Injective c.2} × P ⊕
    ({c : W × W // c.1.val.Nonempty ∧ c.2.val.Nonempty} × P × P)
  let ι := J × ℝ
  let pr : J → P × P := Sum.elim (fun j ↦ (j.2, j.2)) fun j ↦ j.2
  let good : J → Set (X × X) := Sum.elim
    (fun j ↦ {z | ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧
      Tendsto j.1.val.1 u (𝓝 z.1) ∧ Tendsto j.1.val.2 u (𝓝 z.2)})
    fun j ↦ {z | z.1 ≠ z.2 ∧ z.1 ∈ j.1.val.1.val ∧ z.2 ∈ j.1.val.2.val}
  have hι : #ι ≤ 2 ^ 𝔠 := by
    have hmul {a b : Cardinal} (ha : a ≤ 2 ^ 𝔠) (hb : b ≤ 2 ^ 𝔠) : a * b ≤ 2 ^ 𝔠 :=
      mul_le_of_le h0 ha hb
    have hs : #(ℕ → X) ≤ 2 ^ 𝔠 := by
      rw [← power_def, mk_nat]
      refine (power_le_power_right hXc).trans ?_
      rw [← power_mul, continuum_mul_aleph0]
    simp only [ι, J, mk_prod, mk_sum, lift_id, mk_real]
    refine hmul (add_le_of_le h0 (hmul ((mk_subtype_le _).trans ?_) hP)
      (hmul ((mk_subtype_le _).trans ?_) (hmul hP hP))) hc
    · simpa only [mk_prod, lift_id] using hmul hs hs
    · simpa only [mk_prod, lift_id] using hmul (hWc.trans hc) (hWc.trans hc)
  obtain ⟨f, hfS, hf⟩ := PairedCompact.exists_disjoint_choice (aleph0_lt_continuum.trans (cantor _))
    hι (fun i : ι ↦ {z : X × X | z ∈ good i.1 ∧ z.1 ∉ A ∧ z.2 ∉ A}) fun i F hF ↦ by
      have hFA : #↥(F ∪ A) < 2 ^ 𝔠 := (mk_union_le _ _).trans_lt (add_lt_of_lt h0 hF hA)
      obtain ⟨j | j, r⟩ := i
      · obtain ⟨u, hu, z, w, hz, hw, h1, h2⟩ := hlim _ _ j.1.property.1 j.1.property.2 _ hFA
        exact ⟨(z, w), ⟨⟨u, hu, hz, hw⟩, fun h ↦ h1 (.inr h), fun h ↦ h2 (.inr h)⟩,
          fun h ↦ h1 (.inl h), fun h ↦ h2 (.inl h)⟩
      · obtain ⟨z, hz, h1⟩ := hpt _ (hW.isOpen j.1.val.1.property) j.1.property.1 _ hFA
        obtain ⟨w, hw, h2⟩ := hpt _ (hW.isOpen j.1.val.2.property) j.1.property.2
          (insert z (F ∪ A)) (mk_insert_le.trans_lt (add_lt_of_lt h0 hFA
            (one_lt_aleph0.trans_le h0)))
        exact ⟨(z, w), ⟨⟨fun h ↦ h2 (.inl h.symm), hz, hw⟩, fun h ↦ h1 (.inr h),
          fun h ↦ h2 (.inr (.inr h))⟩, fun h ↦ h1 (.inl h), fun h ↦ h2 (.inr (.inl h))⟩
  have huniq {i j : ι} {z : X} (hi : z = (f i).1 ∨ z = (f i).2) (hj : z = (f j).1 ∨ z = (f j).2) :
      i = j := by
    by_contra h
    exact disjoint_left.1 (hf i j h) hi hj
  obtain ⟨σ, hσ, h1⟩ := PairedCompact.exists_swap hf
  have h2 (i : ι) : σ (f i).2 = (f i).1 := by rw [← h1, hσ]
  let mem (z : X) : Prop := ∃ i, z = (f i).1 ∨ z = (f i).2
  let τ (z : X) : X := if mem z then σ z else z
  let ℓ (z : X) : P := if h : mem z then
    if z = (f h.choose).1 then (pr h.choose.1).1 else (pr h.choose.1).2 else o
  have hτ₁ (i : ι) : τ (f i).1 = (f i).2 := (ite_eq_left (c := mem _) ⟨i, .inl rfl⟩).trans (h1 i)
  have hτ₂ (i : ι) : τ (f i).2 = (f i).1 := (ite_eq_left (c := mem _) ⟨i, .inr rfl⟩).trans (h2 i)
  have hℓ₁ (i : ι) : ℓ (f i).1 = (pr i.1).1 := by
    have h : mem (f i).1 := ⟨i, .inl rfl⟩
    have hi : h.choose = i := huniq h.choose_spec (.inl rfl)
    simp only [ℓ, dite_eq_left h, hi, ite_true]
  have hℓ₂ (i : ι) : ℓ (f i).2 = (pr i.1).2 := by
    have h : mem (f i).2 := ⟨i, .inr rfl⟩
    have hi : h.choose = i := huniq h.choose_spec (.inr rfl)
    simp only [ℓ, dite_eq_left h, hi]
    split_ifs with he
    · obtain ⟨j | j, r⟩ := i
      · rfl
      · exact ((hfS (.inr j, r)).1.1 he.symm).elim
    · rfl
  -- Among the pairs that satisfy a request, some avoid a given countable set.
  have hav (j : J) (D : Set X) (hD : D.Countable) : ∃ r : ℝ, (f (j, r)).1 ∉ D := by
    by_contra! h
    have hinj : Function.Injective fun r : ℝ ↦ (⟨(f (j, r)).1, h r⟩ : D) := fun r s hrs ↦
      congrArg Prod.snd (huniq (i := (j, r)) (j := (j, s)) (.inl rfl)
        (.inl (congrArg Subtype.val hrs)))
    have := hD.to_subtype
    exact not_countable (α := ℝ) hinj.countable
  refine ⟨⟨τ, fun z ↦ ?_, ℓ, fun a b ha hb p D hD ↦ ?_, fun U V hU hV hUn hVn p q D hD ↦ ?_⟩,
    fun x hx ↦ ?_⟩
  · by_cases h : mem z
    · obtain ⟨i, rfl | rfl⟩ := h
      · rw [hτ₁, hτ₂]
      · rw [hτ₂, hτ₁]
    · have : τ z = z := ite_eq_right h
      rw [this, this]
  · let j : J := .inl (⟨(a, b), ha, hb⟩, p)
    obtain ⟨r, hr⟩ := hav j D hD
    obtain ⟨u, hu, h3, h4⟩ := (hfS (j, r)).1
    exact ⟨u, hu, _, hr, hℓ₁ _, (hτ₁ (j, r)).symm ▸ hℓ₂ _, h3, (hτ₁ (j, r)).symm ▸ h4⟩
  · obtain ⟨x, hx⟩ := hUn
    obtain ⟨y, hy⟩ := hVn
    obtain ⟨U', hU', hxU, hUU⟩ := hW.exists_subset_of_mem_open hx hU
    obtain ⟨V', hV', hyV, hVV⟩ := hW.exists_subset_of_mem_open hy hV
    let j : J := .inr (⟨(⟨U', hU'⟩, ⟨V', hV'⟩), ⟨_, hxU⟩, ⟨_, hyV⟩⟩, p, q)
    obtain ⟨r, hr⟩ := hav j D hD
    obtain ⟨-, h3, h4⟩ := (hfS (j, r)).1
    exact ⟨_, hr, hUU h3, (hτ₁ (j, r)).symm ▸ hVV h4, hℓ₁ _, (hτ₁ (j, r)).symm ▸ hℓ₂ _⟩
  · have h : ¬mem x := by
      rintro ⟨i, rfl | rfl⟩
      · exact (hfS i).2.1 hx
      · exact (hfS i).2.2 hx
    exact ⟨ite_eq_right h, dite_eq_right h⟩

/-- A set of at most `𝔠` points that has a limit point which is not a limit point of any countable
subset. -/
theorem exists_witness : ∃ (A : Set X) (x : X), #A ≤ 𝔠 ∧ x ∈ closure A ∧
    ∀ C ⊆ A, C.Countable → x ∉ closure C := by
  obtain ⟨B, hB, hBc⟩ := (PairGround.weight (X := X)).out
  obtain ⟨H, p, hp, hpH, hH⟩ := Layered.exists_countably_closed (PairGround.not_tight (X := X))
  have hrep (b : B) : ∃ x, (b.val ∩ H).Nonempty → x ∈ b.val ∩ H := by
    by_cases h : (b.val ∩ H).Nonempty
    · exact ⟨h.some, fun _ ↦ h.some_mem⟩
    · exact ⟨p, fun h' ↦ (h h').elim⟩
  choose r hr using hrep
  refine ⟨H ∩ range r, p, (mk_le_mk_of_subset inter_subset_right).trans (mk_range_le.trans hBc),
    hB.mem_closure_iff.2 fun b hb hpb ↦ ?_,
    fun C hC hCc h ↦ hpH (hH C (hC.trans inter_subset_left) hCc h)⟩
  have hn := hr ⟨b, hb⟩ (mem_closure_iff.1 hp b (hB.isOpen hb) hpb)
  exact ⟨_, hn.1, hn.2, mem_range_self _⟩

variable (X) in
/-- A dense subspace of cardinality `𝔠` or `2 ^ 𝔠` with a layered pairing and a set of fixed points
in a given layer that is large with respect to closures of countable sets. -/
theorem exists_dense (P : Type) [Countable P] (o : P) (b : Bool) :
    ∃ (Y : Set X) (S : LayeredPairing Y P), Dense Y ∧ #Y = fanSize b ∧
      S.HasFixedLimit o := by
  have hc : 𝔠 < 2 ^ 𝔠 := cantor _
  obtain ⟨A, x, hA, hx, hAx⟩ := exists_witness (X := X)
  have h1 : (1 : Cardinal) ≤ 𝔠 := one_le_aleph0.trans aleph0_le_continuum
  have hA' : #↥(insert x A) ≤ 𝔠 := mk_insert_le.trans (add_le_of_le aleph0_le_continuum hA h1)
  have hPc : #P ≤ 2 ^ 𝔠 := mk_le_aleph0.trans (aleph0_le_continuum.trans hc.le)
  obtain ⟨R, hR⟩ := exists_layeredPairing hPc o (hA'.trans_lt hc)
  obtain ⟨W, hW, hWc⟩ := (PairGround.weight (X := X)).out
  have := PairGround.nonempty (X := X)
  have hrep (w : W) : ∃ y, w.val.Nonempty → y ∈ w.val := by
    by_cases h : w.val.Nonempty
    · exact ⟨h.some, fun _ ↦ h.some_mem⟩
    · exact ⟨x, fun h' ↦ (h h').elim⟩
  choose r hr using hrep
  obtain ⟨E, hE⟩ := le_mk_iff_exists_set.1 (hc.le.trans (PairGround.mk_eq (X := X)).ge)
  -- It is enough to find a set that contains the points chosen so far.
  suffices h : ∃ Y : Set X, insert x A ∪ range r ⊆ Y ∧ #Y = fanSize b ∧ ∃ S : LayeredPairing Y P,
      ∀ y : Y, (S.partner y).val = R.partner y ∧ S.level y = R.level y by
    obtain ⟨Y, hY, hYc, S, hS⟩ := h
    have hAY : insert x A ⊆ Y := subset_union_left.trans hY
    refine ⟨Y, S, dense_iff_inter_open.2 fun U hU ⟨y, hy⟩ ↦ ?_, hYc, ?_⟩
    · obtain ⟨w, hw, hyw, hwU⟩ := hW.exists_subset_of_mem_open hy hU
      exact ⟨r ⟨w, hw⟩, hwU (hr ⟨w, hw⟩ ⟨y, hyw⟩), hY (.inr (mem_range_self _))⟩
    · refine ⟨Subtype.val ⁻¹' A, ⟨x, hAY (mem_insert _ _)⟩, ?_, fun C hC hCc h ↦ ?_,
        fun y hy ↦ ?_⟩
      · rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
          Subtype.image_preimage_coe, inter_eq_self_of_subset_right ((subset_insert _ _).trans hAY)]
        exact hx
      · rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at h
        exact hAx _ (image_subset_iff.2 hC) (hCc.image _) h
      · have hy' : y.val ∈ insert x A := hy.imp (fun h ↦ congrArg Subtype.val h) id
        exact ⟨Subtype.ext ((hS y).1.trans (hR _ hy').1), (hS y).2.trans (hR _ hy').2⟩
  cases b with
  | false =>
    obtain ⟨Y, hY, hYc, S, hS⟩ := R.exists_small PairGround.weight
      (D := insert x A ∪ range r ∪ E) ((mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
        ((mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum hA' (mk_range_le.trans hWc)))
        hE.le)) ⟨x, .inl (.inl (mem_insert _ _))⟩
    exact ⟨Y, subset_union_left.trans hY, le_antisymm hYc
      (hE.ge.trans (mk_le_mk_of_subset (subset_union_right.trans hY))), S, hS⟩
  | true =>
    exact ⟨univ, subset_univ _, mk_univ.trans PairGround.mk_eq, R.onUniv, fun _ ↦ ⟨rfl, rfl⟩⟩

end Recursion

end LayeredPairing

end TopologyByExample
