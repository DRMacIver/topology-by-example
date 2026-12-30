/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.CichonDiagram
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Cardinals.SpacesAdvanced
import TopologyByExample.Axioms.MeagreCovering
import all TopologyByExample.OpenProblems.Resolved.OmegaDenseGame

/-!
# A separation of open dense selections under Martin's axiom

When the covering number of the meagre ideal is the continuum, construct two
subsets of Baire space with single selection for ω-covers whose pointwise maxima
are cofinal in the pointwise order. The construction follows the idea of
Bartoszyński, Shelah and Tsaban in *Additivity properties of topological
diagonalizations*. Each diagonal choice persists as we adjoin more points.
The dense seeds ensure that the conditions on the next pair are dense open.

Pass to the Pixley–Roy spaces as in Aurichi, Spadaro and Zdomskyy,
*Selective versions of chain condition-type properties*, Theorems 2.6 and 2.9.
On their sum, the families of coordinate bounds witness failure of simultaneous
selection. For each choice of bounds there are two open sets, one in each
summand, which no chosen member meets simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2606

open Opit2Ch01To17 SelectionPrinciples SetTheory CardinalCharacteristics Cardinals
open LuzinGeneric OmegaDenseGame

private abbrev B := ℕ → ℕ
private abbrev I : Type := Cardinal.continuum.ord.ToType

private theorem small (a : I) : #(Iio a) < 𝔠 := by
  have h : Cardinal.ord #I = Ordinal.type (α := I) (· < ·) := by
    unfold I
    rw [mk_ord_toType, Ordinal.type_toType]
  simpa only [I, mk_ord_toType] using mk_Iio_lt a h

private theorem small_fin {S : Set B} (hS : #S < 𝔠) : #(Finset S) < 𝔠 :=
  (mk_finset_le_max_aleph0 _).trans_lt (max_lt aleph0_lt_continuum hS)

private theorem small_select (hm : meagreCoveringNumber = 𝔠) {S : Set B}
    (hs : #S < 𝔠) (V : OpenSequences B)
    (hV : ∀ n, OmegaCovers (fun k ↦ V n k) S) :
    ∃ f : B, OmegaCovers (fun n ↦ V n (f n)) S := by
  classical
  have hu (F : Finset S) (n : ℕ) : ∃ k, ↑(F.image Subtype.val) ⊆ (V n k : Set B) := by
    refine hV n (F.image Subtype.val) ?_
    intro x hx
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hx
    exact z.property
  choose g hg using hu
  obtain ⟨f, hf⟩ := hasCommonMatch_iff.mpr ((small_fin hs).trans_eq hm.symm) _ le_rfl g
  refine ⟨f, fun F hF ↦ ?_⟩
  let G : Finset S := F.attach.image fun x ↦ ⟨x.val, hF x.property⟩
  obtain ⟨n, hn⟩ := hf G
  refine ⟨n, ?_⟩
  change (F : Set B) ⊆ (V n (f n) : Set B)
  rw [hn]
  refine fun x hx ↦ hg G n ?_
  exact Finset.mem_image.mpr ⟨⟨x, hF hx⟩, Finset.mem_image.mpr
    ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩, rfl⟩

/- A coordinate permutation lets one avoid two families of meagre sets
while ensuring that the maximum of the pair beats the prescribed bound. -/
private def swapLow (k x : ℕ) : ℕ :=
  if x ≤ k then x + k + 1 else if x ≤ 2 * k + 1 then x - (k + 1) else x

private def reflLow (d : B) : B ≃ₜ B where
  toFun x n := swapLow (d n) (x n)
  invFun x n := swapLow (d n) (x n)
  left_inv x := by
    funext n
    dsimp [swapLow]
    split_ifs <;> omega
  right_inv x := by
    funext n
    dsimp [swapLow]
    split_ifs <;> omega
  continuous_toFun := continuous_pi fun n ↦ (continuous_of_discreteTopology
    (f := swapLow (d n))).comp (continuous_apply n)
  continuous_invFun := continuous_pi fun n ↦ (continuous_of_discreteTopology
    (f := swapLow (d n))).comp (continuous_apply n)

private theorem avoid (hm : meagreCoveringNumber = 𝔠) (d : B)
    (M : Bool → Set (Set B)) (hc : ∀ i, #(M i) < 𝔠)
    (he : ∀ i, ∀ T ∈ M i, IsOpen T ∧ Dense T) :
    ∃ x : Bool → B, (∀ n, d n < max (x false n) (x true n)) ∧
      ∀ i, ∀ T ∈ M i, x i ∈ T := by
  let e : Bool → B ≃ₜ B := fun i ↦ if i then reflLow d else Homeomorph.refl B
  let A (i : Bool) := (fun T : Set B ↦ ((e i) ⁻¹' T)ᶜ) '' M i
  have ha (i : Bool) : #(A i) < 𝔠 := mk_image_le.trans_lt (hc i)
  have hb (i : Bool) : ∀ S ∈ A i, IsMeagre S := by
    rintro _ ⟨T, ht, rfl⟩
    obtain ⟨ho, hd⟩ := he i T ht
    exact (isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨ho.preimage (e i).continuous, hd.preimage (e i).isOpenMap⟩).2.isMeagre
  have hne : ⋃₀ (A false ∪ A true) ≠ Set.univ :=
    sUnion_ne_univ_of_mk_lt_meagreCoveringNumber
      (fun T h ↦ Or.elim h (hb false T) (hb true T))
      (mk_union_le _ _ |>.trans_lt ((add_lt_of_lt aleph0_lt_continuum.le
        (ha false) (ha true)).trans_eq hm.symm))
  obtain ⟨x, hx⟩ := Set.nonempty_compl.mpr hne
  refine ⟨fun i ↦ e i x, fun n ↦ ?_, fun i T ht ↦ ?_⟩
  · change d n < max (x n) (swapLow (d n) (x n))
    unfold swapLow
    split_ifs <;> omega
  by_contra hn
  apply hx
  have h : ((e i) ⁻¹' T)ᶜ ∈ A i := mem_image_of_mem _ ht
  exact ⟨((e i) ⁻¹' T)ᶜ, by cases i <;> first | exact Or.inl h | exact Or.inr h, hn⟩

private abbrev Rows := ℕ → Opens B

private def Covers (U : Rows) (S : Set B) := OmegaCovers (fun n ↦ U n) S

private def extensions (S : Set B) (U : Set Rows) : Set (Set B) :=
  {T | ∃ R ∈ U, Covers R S ∧ ∃ F : Finset B, (F : Set B) ⊆ S ∧
    extensionSet (fun n ↦ R n) F = T}

private theorem few {S : Set B} (hs : #S < 𝔠) {U : Set Rows} (hu : #U < 𝔠) :
    #(extensions S U) < 𝔠 := by
  classical
  let E (p : ↥U × Finset S) :=
    extensionSet (fun n ↦ p.1.val n) (p.2.image Subtype.val)
  have h : extensions S U ⊆ range E := by
    rintro _ ⟨R, hr, _, F, hF, rfl⟩
    let G : Finset S := F.attach.image fun x ↦ ⟨x.val, hF x.property⟩
    have he : G.image Subtype.val = F := by
      ext x
      simpa [G] using (fun hx : x ∈ F ↦ hF hx)
    exact ⟨(⟨R, hr⟩, G), by simp only [E, he]⟩
  refine ((mk_le_mk_of_subset h).trans mk_range_le).trans_lt ?_
  rw [mk_prod, lift_id, lift_id]
  exact mul_lt_of_lt aleph0_lt_continuum.le hu (small_fin hs)

/- Each Boolean index labels one of the two subspaces. Record both new points
and the choices for the array considered at this stage. -/
private structure StageData where
  x : Bool → B
  f : Bool → B

private def prior (S : Set B) (a : I) (p : ∀ b, b < a → StageData) (i : Bool) :=
  S ∪ range (fun b : Iio a ↦ (p b.val b.property).x i)

private def diag (V : OpenSequences B) (f : B) : Rows := fun n ↦ V n (f n)

private def Step (S : Set B) (d : I → B) (V : I → OpenSequences B)
    (a : I) (p : ∀ b, b < a → StageData) (z : StageData) : Prop :=
  (∀ n, d a n < max (z.x false n) (z.x true n)) ∧
  ∀ i, let T := prior S a p i
       (∀ b (hb : b < a), let R := diag (V b) ((p b hb).f i)
         Covers R T → Covers R (insert (z.x i) T)) ∧
       ((∀ n, OmegaCovers (fun k ↦ V a n k) (insert (z.x i) T)) →
         Covers (diag (V a) (z.f i)) (insert (z.x i) T))

private theorem step (hm : meagreCoveringNumber = 𝔠) (S : Set B) (hc : S.Countable)
    (hd : Dense S) (d : I → B) (V : I → OpenSequences B)
    (a : I) (p : ∀ b, b < a → StageData) : ∃ z, Step S d V a p z := by
  classical
  let T := prior S a p
  let R (i : Bool) (b : Iio a) := diag (V b) ((p b b.property).f i)
  have ht (i) : #(T i) < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le
      ((mk_le_aleph0_iff.mpr hc.to_subtype).trans_lt aleph0_lt_continuum)
      (mk_range_le.trans_lt (small a)))
  let M (i) := extensions (T i) (range (R i))
  have he (i) : ∀ W ∈ M i, IsOpen W ∧ Dense W := by
    rintro _ ⟨U, _, hu, F, hF, rfl⟩
    exact ⟨isOpen_extensionSet (fun n ↦ (U n).isOpen) F,
      dense_extensionSet (hd.mono subset_union_left) hu hF⟩
  obtain ⟨x, hx, hm'⟩ := avoid hm (d a) M
    (fun i ↦ few (ht i) (mk_range_le.trans_lt (small a))) he
  have sel (i) : ∃ f, (∀ n, OmegaCovers (fun k ↦ V a n k) (insert (x i) (T i))) →
        Covers (diag (V a) f) (insert (x i) (T i)) := by
    by_cases h : ∀ n, OmegaCovers (fun k ↦ V a n k) (insert (x i) (T i))
    · obtain ⟨f, hf⟩ := small_select hm
        (mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le (ht i))) (V a) h
      exact ⟨f, fun _ ↦ hf⟩
    exact ⟨fun _ ↦ 0, fun e ↦ (h e).elim⟩
  choose f hf using sel
  refine ⟨⟨x, f⟩, hx, fun i ↦ ⟨?_, hf i⟩⟩
  intro b hb R' hR
  exact omegaCovers_insert fun F hF ↦ hm' i _
    ⟨R', mem_range_self (f := R i) ⟨b, hb⟩, hR, F, hF, rfl⟩

private theorem run (hm : meagreCoveringNumber = 𝔠) (S : Set B) (hc : S.Countable)
    (hd : Dense S) (d : I → B) (V : I → OpenSequences B) :
    ∃ p : I → StageData, ∀ a, Step S d V a (fun b _ ↦ p b) (p a) := by
  let ex := step hm S hc hd d V
  let p : I → StageData := wellFounded_lt.fix fun a r ↦ (ex a r).choose
  refine ⟨p, fun a ↦ ?_⟩
  have hp : p a = (ex a fun b _ ↦ p b).choose := wellFounded_lt.fix_eq _ a
  rw [hp]
  exact (ex a _).choose_spec

private def Selects (S : Set B) : Prop :=
  ∀ V : OpenSequences B, (∀ n, OmegaCovers (fun k ↦ V n k) S) →
    ∃ f, Covers (diag V f) S

private theorem limit (S : Set B) (x : I → B) (R : Rows) {a : I} {J : Set I}
    (ha : a ∈ J) (hj : IsLowerSet J)
    (hh : ∀ b ∈ J, a ≤ b → Covers R (S ∪ x '' Iic b)) :
    Covers R (S ∪ x '' J) := by
  let T (b : ↥J) := S ∪ x '' Iic (max a b.val)
  let : Nonempty J := ⟨⟨a, ha⟩⟩
  have hd : Directed (· ⊆ ·) T := by
    intro b c
    rcases le_total b.val c.val with h | h
    · exact ⟨c, union_subset_union_right _ (image_mono
        (Iic_subset_Iic.mpr (max_le_max_left a h))), Subset.rfl⟩
    exact ⟨b, Subset.rfl, union_subset_union_right _ (image_mono
      (Iic_subset_Iic.mpr (max_le_max_left a h)))⟩
  have hm (b : ↥J) : max a b.val ∈ J := by
    rcases max_choice a b.val with h | h
    · rw [h]; exact ha
    rw [h]; exact b.property
  have ht : S ∪ x '' J = ⋃ b, T b := by
    ext z
    constructor
    · rintro (h | ⟨b, hb, rfl⟩)
      · exact mem_iUnion.mpr ⟨⟨a, ha⟩, Or.inl h⟩
      exact mem_iUnion.mpr ⟨⟨b, hb⟩, Or.inr ⟨b, mem_Iic.mpr (le_max_right _ _), rfl⟩⟩
    intro h
    obtain ⟨b, h | ⟨c, hc, rfl⟩⟩ := mem_iUnion.mp h
    · exact Or.inl h
    exact Or.inr ⟨c, hj hc (hm b), rfl⟩
  rw [ht]
  exact omegaCovers_iUnion T hd fun b ↦ hh _ (hm b) (le_max_left _ _)

private theorem persists {S : Set B} {d : I → B} {V : I → OpenSequences B}
    {p : I → StageData} (hp : ∀ a, Step S d V a (fun b _ ↦ p b) (p a))
    (hv : Function.Surjective V) (i : Bool) :
    Selects (S ∪ range fun a ↦ (p a).x i) := by
  rintro W hw
  obtain ⟨a, rfl⟩ := hv W
  let x (b) := (p b).x i
  let R := diag (V a) ((p a).f i)
  have ht (b : I) : S ∪ x '' Iic b = insert (x b) (prior S b (fun c _ ↦ p c) i) := by
    rw [← insert_Iio, image_insert_eq, union_insert, image_eq_range]
    rfl
  have all (b : I) (hab : a ≤ b) : Covers R (S ∪ x '' Iic b) := by
    induction b using WellFoundedLT.induction with
    | ind b ih =>
      rcases hab.eq_or_lt with h | h
      · subst b
        rw [ht]
        apply ((hp a).2 i).2
        rw [← ht]
        exact fun n F hF ↦ hw n F
          (hF.trans (union_subset_union_right _ (image_subset_range _ _)))
      rw [ht]
      apply ((hp b).2 i).1 a h
      have hc := limit S x R (J := Iio b) h (IsLowerSet.Iio b) fun c hc ↦ ih c hc
      rw [image_eq_range] at hc
      exact hc
  refine ⟨(p a).f i, ?_⟩
  simpa only [image_univ] using limit S x R (J := Set.univ) (mem_univ a)
    isLowerSet_univ (fun b _ ↦ all b)

private theorem pair (hm : meagreCoveringNumber = 𝔠) :
    ∃ X Y : Set B, Selects X ∧ Selects Y ∧
      ∀ d : B, ∃ x ∈ X, ∃ y ∈ Y, ∀ n, d n < max (x n) (y n) := by
  obtain ⟨S, hc, hd⟩ := exists_countable_dense B
  have hi : #I = 𝔠 := mk_ord_toType _
  have hb : #B = 𝔠 := by simp [B, mk_pi, prod_const]
  obtain ⟨e⟩ := hb.le.trans_eq hi.symm
  obtain ⟨w⟩ := (cardinal_openSequences (Y := B)).trans_eq hi.symm
  let d := Function.invFun e
  let V := Function.invFun w
  obtain ⟨p, hp⟩ := run hm S hc hd d V
  have hv : Function.Surjective V := (Function.leftInverse_invFun w.injective).surjective
  refine ⟨_, _, persists hp hv false, persists hp hv true, fun z ↦
    ⟨_, Or.inr (mem_range_self (e z)), _, Or.inr (mem_range_self (e z)), ?_⟩⟩
  simpa only [d, Function.leftInverse_invFun e.injective z] using (hp (e z)).1

/-! ## Single selections in the Pixley–Roy spaces -/

open PixleyRoy

private abbrev Region (S : Set B) (C : Set B) : Set S := Subtype.val ⁻¹' C

private def Basis (S : Set B) (C : ℕ → Set B) : Prop :=
  (∀ n, IsClopen (C n)) ∧ ∀ (F : Finset S) (U : Set S), IsOpen U → (F : Set S) ⊆ U →
    ∃ n, (F : Set S) ⊆ Region S (C n) ∧ Region S (C n) ⊆ U

private theorem basis (S : Set B) : ∃ C, Basis S C := by
  classical
  obtain ⟨D, hD, hc, hd⟩ := (isTopologicalBasis_isClopen (X := B)).exists_countable
  let : Countable D := hc.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset D)
  let C (n) := ⋃ b ∈ e n, b.val
  refine ⟨C, fun n ↦ isClopen_biUnion_finset fun b _ ↦ hD b.property,
    fun F U hu hf ↦ ?_⟩
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  have sub (x : ↥F) : ∃ b : D, x.val.val ∈ b.val ∧ b.val ⊆ V := by
    obtain ⟨b, hb, hx, hv'⟩ := hd.exists_subset_of_mem_open (hf x.property) hv
    exact ⟨⟨b, hb⟩, hx, hv'⟩
  choose b hb hs using sub
  obtain ⟨n, hn⟩ := he (F.attach.image b)
  refine ⟨n, fun x hx ↦ mem_iUnion₂.mpr ⟨b ⟨x, hx⟩, ?_, hb ⟨x, hx⟩⟩, ?_⟩
  · rw [hn]
    exact Finset.mem_image_of_mem _ (Finset.mem_attach _ _)
  intro x hx
  obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp hx
  rw [hn] at hu
  obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hu
  exact hs y hx

/- We reserve a block of rows for each clopen W in the basis. A clopen C
gives a single choice working for every finite subset of W ∩ C. -/
private def Usable {S : Set B} (A : Set (Set (PixleyRoy S))) (W C : Set B) : Prop :=
  ∃ U ∈ A, ∀ F : Finset S, (F : Set S) ⊆ Region S W → (F : Set S) ⊆ Region S C →
    (interval F (Region S W) ∩ U).Nonempty

private theorem row {S : Set B} {C : ℕ → Set B} (hc : Basis S C)
    {A : Set (Set (PixleyRoy S))} (ha : A ∈ openDenseFamilies (PixleyRoy S))
    {W : Set B} (hw : IsClopen W) (F : Finset B) (hf : (F : Set B) ⊆ S) :
    ∃ k, Usable A W (C k) ∧ (F : Set B) ⊆ C k ∪ Wᶜ := by
  classical
  let G : Finset S := F.attach.image fun x ↦ ⟨x.val, hf x.property⟩
  let H := G.filter (fun x ↦ x.val ∈ W)
  have hh : (H : Set S) ⊆ Region S W := fun _ h ↦ (Finset.mem_filter.mp h).2
  obtain ⟨P, ⟨hP, hPW⟩, U, hu, hpu⟩ := ha.2.inter_open_nonempty _
    (isOpen_interval H (hw.isOpen.preimage continuous_subtypeVal))
    ⟨⟨H⟩, Finset.Subset.refl _, hh⟩
  obtain ⟨V, hv, hPV, hs⟩ := isOpen_iff.mp (ha.1 U hu).1 P hpu
  obtain ⟨k, hk, hsub⟩ := hc.2 P.toFinset V hv hPV
  refine ⟨k, ⟨U, hu, fun E hw' hc' ↦ ?_⟩, ?_⟩
  · refine ⟨⟨E ∪ P.toFinset⟩, ⟨Finset.subset_union_left, ?_⟩, hs ⟨Finset.subset_union_right, ?_⟩⟩
    · exact fun x hx ↦ (Finset.mem_union.mp hx).elim (fun h ↦ hw' h) (fun h ↦ hPW h)
    exact fun x hx ↦ (Finset.mem_union.mp hx).elim (fun h ↦ hsub (hc' h)) (fun h ↦ hPV h)
  intro x hx
  by_cases h : x ∈ W
  · have hG : (⟨x, hf hx⟩ : S) ∈ G := Finset.mem_image.mpr
      ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩
    exact Or.inl (hk (hP (Finset.mem_filter.mpr ⟨hG, h⟩)))
  exact Or.inr h

private theorem block {S : Set B} (hs : Selects S) {C : ℕ → Set B} (hc : Basis S C)
    (A : ℕ → Set (Set (PixleyRoy S))) (ha : ∀ n, A n ∈ openDenseFamilies (PixleyRoy S))
    {W : Set B} (hw : IsClopen W) :
    ∃ U : ℕ → Set (PixleyRoy S), (∀ n, U n ∈ A n) ∧
      ∀ F : Finset S, (F : Set S) ⊆ Region S W →
        ∃ n, (interval F (Region S W) ∩ U n).Nonempty := by
  classical
  let K (n) := {k | Usable (A n) W (C k)}
  have hn (n) : (K n).Nonempty := by
    obtain ⟨k, hk, -⟩ := row hc (ha n) hw ∅ (by simp)
    exact ⟨k, hk⟩
  choose e he using fun n ↦ (Set.to_countable (K n)).exists_eq_range (hn n)
  let V : OpenSequences B := fun n k ↦
    ⟨C (e n k) ∪ Wᶜ, (hc.1 _).isOpen.union hw.compl.isOpen⟩
  have hv (n) : OmegaCovers (fun k ↦ V n k) S := by
    intro F hF
    obtain ⟨k, hk, h⟩ := row hc (ha n) hw F hF
    have hk' : k ∈ K n := hk
    rw [he n] at hk'
    obtain ⟨j, rfl⟩ := hk'
    exact ⟨j, h⟩
  obtain ⟨f, hf⟩ := hs V hv
  have hu (n) : Usable (A n) W (C (e n (f n))) := by
    change e n (f n) ∈ K n
    rw [he]
    exact mem_range_self _
  choose U hU hh using hu
  refine ⟨U, hU, fun F hF ↦ ?_⟩
  obtain ⟨n, h⟩ := hf (F.image Subtype.val) (by
    intro x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
    exact y.property)
  refine ⟨n, hh n F hF fun x hx ↦ ?_⟩
  exact Or.resolve_right (h (Finset.mem_image_of_mem _ hx)) (fun hn ↦ hn (hF hx))

private theorem pixley {S : Set B} (hs : Selects S) :
    SelectionS1 (openDenseFamilies (PixleyRoy S)) (openDenseFamilies (PixleyRoy S)) := by
  intro A ha
  obtain ⟨C, hc⟩ := basis S
  choose U hu hh using fun k ↦ block hs hc (fun n ↦ A (Nat.pair k n))
    (fun _ ↦ ha _) (hc.1 k)
  let V (n : ℕ) := U n.unpair.1 n.unpair.2
  have hv (n) : V n ∈ A n := by simpa [V] using hu n.unpair.1 n.unpair.2
  refine ⟨V, hv, ?_, dense_iff_inter_open.mpr ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (ha _).1 _ (hv n)
  rintro W hw ⟨P, hP⟩
  obtain ⟨T, ht, hPT, hsub⟩ := isOpen_iff.mp hw P hP
  obtain ⟨k, hk, hkt⟩ := hc.2 P.toFinset T ht hPT
  obtain ⟨n, Q, ⟨hq, hq'⟩, hu'⟩ := hh k _ hk
  exact ⟨Q, hsub ⟨hq, hq'.trans hkt⟩, V (Nat.pair k n), mem_range_self _, by simpa [V]⟩

/-! ## The disjoint sum and the families of coordinate bounds -/

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem restrict_select [Nonempty X]
    (h : SelectionS1 (openDenseFamilies X) (openDenseFamilies X))
    (f : X → Y) (hc : Continuous f) (ho : IsOpenMap f)
    (U : ℕ → Set (Set Y)) (hu : ∀ n, U n ∈ openDenseFamilies Y) :
    ∃ V : ℕ → Set Y, (∀ n, V n ∈ U n) ∧ Dense (f ⁻¹' (⋃₀ range V)) := by
  classical
  by_cases hd : ∃ n, ∃ A ∈ U n, Dense (f ⁻¹' A)
  · obtain ⟨n, A, ha, hd⟩ := hd
    have he (m) : (U m).Nonempty := by
      obtain ⟨_, _, B, hb, -⟩ := (hu m).2.inter_open_nonempty _ isOpen_univ
        ⟨f (Classical.arbitrary X), trivial⟩
      exact ⟨B, hb⟩
    choose W hw using he
    let V := Function.update W n A
    refine ⟨V, fun i ↦ ?_, hd.mono (preimage_mono (subset_sUnion_of_mem ?_))⟩
    · by_cases hi : i = n
      · simpa [V, hi] using ha
      simpa [V, hi] using hw i
    exact ⟨n, by simp [V]⟩
  push Not at hd
  let T (n : ℕ) := {S | ∃ A ∈ U n, S = f ⁻¹' A ∧ S.Nonempty}
  have ht (n) : T n ∈ openDenseFamilies X := by
    refine ⟨?_, ((hu n).2.preimage ho).mono ?_⟩
    · rintro _ ⟨A, ha, rfl, he⟩
      exact ⟨((hu n).1 A ha).1.preimage hc, he, hd n A ha⟩
    rintro x ⟨A, ha, hx⟩
    exact ⟨f ⁻¹' A, ⟨A, ha, rfl, x, hx⟩, hx⟩
  obtain ⟨W, hw, hw'⟩ := h T ht
  choose V hv he _ using hw
  refine ⟨V, hv, hw'.2.mono ?_⟩
  rintro x ⟨_, ⟨n, rfl⟩, hx⟩
  exact ⟨V n, mem_range_self n, (show x ∈ f ⁻¹' V n from he n ▸ hx)⟩

private theorem sum_select [Nonempty X] [Nonempty Y]
    (hx : SelectionS1 (openDenseFamilies X) (openDenseFamilies X))
    (hy : SelectionS1 (openDenseFamilies Y) (openDenseFamilies Y)) :
    SelectionS1 (openDenseFamilies (X ⊕ Y)) (openDenseFamilies (X ⊕ Y)) := by
  intro U hu
  obtain ⟨A, ha, hd⟩ := restrict_select hx Sum.inl continuous_inl isOpenMap_inl
    (fun n ↦ U (2 * n)) fun n ↦ hu _
  obtain ⟨B, hb, he⟩ := restrict_select hy Sum.inr continuous_inr isOpenMap_inr
    (fun n ↦ U (2 * n + 1)) fun n ↦ hu _
  let V (n : ℕ) := if n % 2 = 0 then A (n / 2) else B (n / 2)
  have hv (n) : V n ∈ U n := by
    unfold V
    split
    · convert ha (n / 2) using 2; omega
    convert hb (n / 2) using 2; omega
  refine ⟨V, hv, ?_, dense_iff_inter_open.mpr ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hu n).1 _ (hv n)
  rintro W hw ⟨x | y, hp⟩
  · obtain ⟨z, hz, _, ⟨n, rfl⟩, hn⟩ :=
      hd.inter_open_nonempty _ (hw.preimage continuous_inl) ⟨x, hp⟩
    exact ⟨Sum.inl z, hz, A n, ⟨2*n, by simp [V]⟩, hn⟩
  obtain ⟨z, hz, _, ⟨n, rfl⟩, hn⟩ :=
    he.inter_open_nonempty _ (hw.preimage continuous_inr) ⟨y, hp⟩
  exact ⟨Sum.inr z, hz, B n, ⟨2*n+1, by simp [V, show (2 * n + 1) / 2 = n by omega]⟩, hn⟩

private abbrev Space (S T : Set B) := PixleyRoy S ⊕ PixleyRoy T

private def low (S : Set B) (n k : ℕ) : Set (PixleyRoy S) :=
  interval ∅ {x : S | x.val n ≤ k}

private theorem low_open (S : Set B) (n k : ℕ) : IsOpen (low S n k) :=
  by
    have h : Continuous (fun x : S ↦ x.val n) := (continuous_apply n).comp continuous_subtypeVal
    exact isOpen_interval _ ((isOpen_discrete (Iic k)).preimage h)

private def test (S T : Set B) (n k : ℕ) : Set (Space S T) :=
  {p | Sum.elim (fun F ↦ F ∈ low S n k) (fun G ↦ G ∈ low T n k) p}

private theorem low_bound {S : Set B} (n : ℕ) (p : PixleyRoy S) :
    ∃ k, ∀ l ≥ k, p ∈ low S n l := by
  refine ⟨p.toFinset.sup (fun x ↦ x.val n), fun l hl ↦ ⟨Finset.empty_subset _, ?_⟩⟩
  exact fun x hx ↦ (Finset.le_sup (f := fun y : S ↦ y.val n) hx).trans hl

private theorem hits {S T : Set B} (n : ℕ) (F : Finset (Set (Space S T))) (hF : Good F) :
    ∃ k, ∀ l ≥ k, Hits (test S T n l) F := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨0, by simp [Hits]⟩
  | insert W F _ ih =>
    obtain ⟨k, hk⟩ := ih (fun U h ↦ hF U (Finset.mem_insert_of_mem h))
    obtain ⟨p, hp⟩ := (hF W (Finset.mem_insert_self _ _)).2
    have hb : ∃ b, ∀ l ≥ b, p ∈ test S T n l := by
      cases p with
      | inl p => exact low_bound n p
      | inr p => exact low_bound n p
    obtain ⟨b, hb⟩ := hb
    refine ⟨max k b, fun l h U hu ↦ ?_⟩
    rcases Finset.mem_insert.mp hu with rfl | hu
    · exact ⟨p, hb l ((le_max_right _ _).trans h), hp⟩
    exact hk l ((le_max_left _ _).trans h) _ hu

private def req {S : Set B} (x : S) := interval ({x} : Finset S) Set.univ

private theorem req_pos {S : Set B} (x : S) : IsOpen (req x) ∧ (req x).Nonempty :=
  ⟨isOpen_interval _ isOpen_univ, ⟨{x}⟩, Finset.Subset.refl _, subset_univ _⟩

private theorem imposs {S T : Set B} (x : S) (y : T) (n k : ℕ)
    (h : k < max (x.val n) (y.val n)) :
    ¬ ((test S T n k ∩ Sum.inl '' req x).Nonempty ∧
       (test S T n k ∩ Sum.inr '' req y).Nonempty) := by
  rintro ⟨⟨_, hp, F, hF, rfl⟩, ⟨_, hq, G, hG, rfl⟩⟩
  change F ∈ low S n k at hp
  change G ∈ low T n k at hq
  exact h.not_ge (max_le (hp.2 (hF.1 (Finset.mem_singleton_self x)))
    (hq.2 (hG.1 (Finset.mem_singleton_self y))))

private theorem failure {S T : Set B}
    (h : ∀ d : B, ∃ x ∈ S, ∃ y ∈ T, ∀ n, d n < max (x n) (y n)) :
    ¬ SelectionS1 (omegaOpenDenseFamilies (Space S T))
      (omegaOpenDenseFamilies (Space S T)) := by
  classical
  intro hsel
  have ht (n) : range (test S T n) ∈ omegaOpenDenseFamilies (Space S T) := by
    apply mem_families
    · rintro _ ⟨k, rfl⟩
      refine ⟨isOpen_sum_iff.mpr ⟨low_open S n k, low_open T n k⟩,
        ⟨Sum.inl ⟨∅⟩, Finset.Subset.refl _, by simp⟩, fun hd ↦ ?_⟩
      obtain ⟨x, hx, y, hy, hh⟩ := h fun _ ↦ k
      let a : S := ⟨x, hx⟩
      let b : T := ⟨y, hy⟩
      apply imposs a b n k (hh n)
      rw [inter_comm, inter_comm (test S T n k)]
      exact ⟨(hd.inter_open_nonempty _ (isOpenMap_inl _ (req_pos a).1)
        ((req_pos a).2.image _)),
        (hd.inter_open_nonempty _ (isOpenMap_inr _ (req_pos b).1)
        ((req_pos b).2.image _))⟩
    intro F hf
    obtain ⟨k, hk⟩ := hits n F hf
    exact ⟨_, mem_range_self k, hk k le_rfl⟩
  obtain ⟨U, hU, hu⟩ := hsel _ ht
  choose d hd using hU
  obtain ⟨x, hx, y, hy, hh⟩ := h d
  let a : S := ⟨x, hx⟩
  let b : T := ⟨y, hy⟩
  let L : Set (Space S T) := Sum.inl '' req a
  let R : Set (Space S T) := Sum.inr '' req b
  have hf : Good {L, R} := by
    intro W hW
    simp only [Finset.mem_insert, Finset.mem_singleton] at hW
    rcases hW with rfl | rfl
    · exact ⟨isOpenMap_inl _ (req_pos a).1, (req_pos a).2.image _⟩
    exact ⟨isOpenMap_inr _ (req_pos b).1, (req_pos b).2.image _⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hu.2 _ hf
  rw [← hd n] at hn
  exact imposs a b _ _ (hh n) ⟨hn L (by simp), hn R (by simp)⟩

/-- If the covering number of the meagre ideal equals the continuum, single
selection for open families with dense union need not give its ω-version. -/
public theorem proved_of_cov (hm : meagreCoveringNumber = 𝔠) :
    ScheepersOpenDenseSelectionNotOmegaOpenDense := by
  obtain ⟨S, T, hs, ht, h⟩ := pair hm
  have : Nonempty (PixleyRoy S) := ⟨⟨∅⟩⟩
  have : Nonempty (PixleyRoy T) := ⟨⟨∅⟩⟩
  exact ⟨Space S T, inferInstance, sum_select (pixley hs) (pixley ht), failure h⟩

/-- In particular, Martin's axiom implies the separation. -/
public theorem proved_of_ma (hma : MartinsAxiom) :
    ScheepersOpenDenseSelectionNotOmegaOpenDense := by
  apply proved_of_cov
  refine le_antisymm meagreCoveringNumber_le_continuum (le_of_not_gt fun h ↦ ?_)
  exact lt_irrefl _ (lt_meagreCoveringNumber_of_countable_forcing (κ := meagreCoveringNumber)
    (fun P _ _ _ ↦ hma _ h P (fun _ _ ↦ Set.to_countable _)))

assert_standard_axioms proved_of_ma

end TopologyByExample.OpenProblems.Resolved.TbeOp2606
