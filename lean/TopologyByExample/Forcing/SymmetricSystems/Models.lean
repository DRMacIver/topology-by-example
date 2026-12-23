/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.ModelSystem
public import TopologyByExample.Forcing.SymmetricSystems.Sys
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# The models

A model is a countable set of members of `H(ℵ₂)` which contains the natural numbers and is closed
under the operations. Isomorphisms of models preserve membership and the operations, and fix the
countable ordinals.

* `Iso.fix_inter`: an isomorphism fixes the common elements.
* `Iso.unique`: there is at most one isomorphism between two models.
* `Iso.image`: the image of a model which is an element is a model.
* `Sys.system`: pairs of a model and a countable ordinal form a `ModelSystem`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E : Sys V} {M N K X x y z ξ : ZFSet.{u}}
  {f g : ZFSet.{u} → ZFSet.{u}}

/-- A countable set of members of `H(ℵ₂)` which is closed under the operations. -/
structure IsModel (E : Sys V) (M : ZFSet.{u}) : Prop where
  /-- It belongs to the ground model. -/
  mem : M ∈ V
  /-- It consists of members of `H(ℵ₂)`. -/
  sub : M ⊆ hered V
  /-- It is countable. -/
  countable : IsCountableIn V M
  /-- It contains the natural numbers. -/
  nat (n : ℕ) : zfNat n ∈ M
  /-- It is closed under the operations. -/
  closed (n : ℕ) : ∀ x ∈ M, ∀ y ∈ M, op E.Φ n x y ∈ M

namespace IsModel

variable (hM : IsModel E M)

include hM

theorem mem_hered : M ∈ hered V := hered_of_countable hM.mem hM.sub hM.countable

theorem empty_mem : ∅ ∈ M := hM.nat 0

theorem insert_mem (hx : x ∈ M) (hy : y ∈ M) : insert x y ∈ M :=
  E.insert_eq x (hM.sub hx) y (hM.sub hy) ▸ hM.closed 5 x hx y hy

theorem pair_mem (hx : x ∈ M) (hy : y ∈ M) : ZFSet.pair x y ∈ M := by
  have h {a} (ha : a ∈ M) : ({a} : ZFSet.{u}) ∈ M := by
    simpa using hM.insert_mem ha hM.empty_mem
  exact hM.insert_mem (h hx) (h (hM.insert_mem hx (h hy)))

theorem subset_of_countable (hx : x ∈ M) (hc : IsCountableIn V x) : x ⊆ M := fun y hy ↦ by
  have hx' := hM.sub hx
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (E.code_omega x hx' hc y hy)
  rw [← E.decode x hx' y hy, hn]
  exact hM.closed 0 x hx _ (hM.nat n)

theorem unpair (h : ZFSet.pair x y ∈ M) : x ∈ M ∧ y ∈ M := by
  have hV := trans hM.mem h
  have hf : {z | z ∈ ZFSet.pair x y}.Finite :=
    (Set.toFinite {({x} : ZFSet.{u}), {x, y}}).subset fun z hz ↦ by simpa [ZFSet.pair] using hz
  have hs := hM.subset_of_countable h (isCountableIn_of_isFiniteIn hV
    (CohenSymmetry.finite_in hV hf))
  have h₂ : ({x, y} : ZFSet.{u}) ∈ M := hs (by simp [ZFSet.pair])
  have hV := trans hM.mem h₂
  have hf : {z | z ∈ ({x, y} : ZFSet.{u})}.Finite :=
    (Set.toFinite {x, y}).subset fun z hz ↦ by simpa using hz
  have hs := hM.subset_of_countable h₂ (isCountableIn_of_isFiniteIn hV
    (CohenSymmetry.finite_in hV hf))
  exact ⟨hs (by simp), hs (by simp)⟩

theorem ord_subset (hx : ξ ∈ M) (h1 : ξ ∈ aleph1In V) : ξ ⊆ M :=
  hM.subset_of_countable hx (isCountableIn_of_mem_aleph1In h1)

/-- The countable ordinals of a model form a countable ordinal. -/
theorem height_mem : M ∩ aleph1In V ∈ aleph1In V := by
  have hV := inter_mem hM.mem (aleph1In_mem (M := V))
  have ho : ZFSet.IsOrdinal (M ∩ aleph1In V) := by
    refine ⟨fun ξ hξ η hη ↦ ?_, fun hx hy hz ↦ ?_⟩
    · obtain ⟨h, h'⟩ := ZFSet.mem_inter.mp hξ
      exact ZFSet.mem_inter.mpr ⟨hM.ord_subset h h' hη,
        isOrdinal_aleph1In.isTransitive _ h' hη⟩
    · exact (isOrdinal_aleph1In.mem (ZFSet.mem_inter.mp hz).2).isTransitive.mem_trans hx hy
  have hc := isCountableIn_of_subset hV hM.mem (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hM.countable
  obtain h | h | h := ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_aleph1In (M := V))
  · exact h
  · exact (not_isCountableIn_aleph1In (h ▸ hc)).elim
  · exact (not_isCountableIn_aleph1In
      (isCountableIn_of_subset aleph1In_mem hV (ho.isTransitive _ h) hc)).elim

theorem height_mem_of_mem (hX : X ∈ M) (h : IsModel E X) : X ∩ aleph1In V ∈ M ∩ aleph1In V :=
  ZFSet.mem_inter.mpr
    ⟨E.height X (hM.sub hX) ▸ hM.closed 4 X hX ∅ hM.empty_mem, h.height_mem⟩

end IsModel

/-- An isomorphism of models. -/
structure Iso (E : Sys V) (M N : ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- It maps into the second model. -/
  maps : ∀ x ∈ M, f x ∈ N
  /-- It is onto. -/
  surj : ∀ y ∈ N, ∃ x ∈ M, f x = y
  /-- It preserves membership. -/
  mem_iff : ∀ x ∈ M, ∀ y ∈ M, x ∈ y ↔ f x ∈ f y
  /-- It preserves the operations. -/
  op_eq : ∀ n, ∀ x ∈ M, ∀ y ∈ M, f (op E.Φ n x y) = op E.Φ n (f x) (f y)
  /-- It fixes the countable ordinals. -/
  fix : ∀ ξ ∈ aleph1In V, ξ ∈ M → f ξ = ξ
  /-- The models have the same countable ordinals. -/
  back : ∀ ξ ∈ aleph1In V, ξ ∈ N → ξ ∈ M

namespace Iso

theorem refl (M : ZFSet.{u}) : Iso E M M id :=
  ⟨fun _ h ↦ h, fun y h ↦ ⟨y, h, rfl⟩, fun _ _ _ _ ↦ Iff.rfl, fun _ _ _ _ _ ↦ rfl, fun _ _ _ ↦ rfl,
    fun _ _ h ↦ h⟩

theorem congr (h : Iso E M N f) (hM : IsModel E M) (he : ∀ x ∈ M, g x = f x) : Iso E M N g := by
  refine ⟨fun x hx ↦ he x hx ▸ h.maps x hx, fun y hy ↦ ?_, fun x hx y hy ↦ ?_, fun n x hx y hy ↦ ?_,
    fun ξ h1 hξ ↦ (he ξ hξ).trans (h.fix ξ h1 hξ), h.back⟩
  · obtain ⟨x, hx, rfl⟩ := h.surj y hy
    exact ⟨x, hx, he x hx⟩
  · rw [he x hx, he y hy, h.mem_iff x hx y hy]
  · rw [he x hx, he y hy, he _ (hM.closed n x hx y hy), h.op_eq n x hx y hy]

theorem comp (h : Iso E M N f) (h' : Iso E N K g) : Iso E M K (g ∘ f) := by
  refine ⟨fun x hx ↦ h'.maps _ (h.maps x hx), fun y hy ↦ ?_, fun x hx y hy ↦ ?_,
    fun n x hx y hy ↦ ?_, fun ξ h1 hξ ↦ ?_, fun ξ h1 hξ ↦ h.back ξ h1 (h'.back ξ h1 hξ)⟩
  · obtain ⟨z, hz, rfl⟩ := h'.surj y hy
    obtain ⟨x, hx, rfl⟩ := h.surj z hz
    exact ⟨x, hx, rfl⟩
  · rw [h.mem_iff x hx y hy, h'.mem_iff _ (h.maps x hx) _ (h.maps y hy)]; rfl
  · simp only [Function.comp, h.op_eq n x hx y hy,
      h'.op_eq n _ (h.maps x hx) _ (h.maps y hy)]
  · have hf := h.fix ξ h1 hξ
    simp only [Function.comp, hf]
    exact h'.fix ξ h1 (hf ▸ h.maps ξ hξ)

variable (h : Iso E M N f) (hM : IsModel E M) (hN : IsModel E N)

include h hM hN

/-- An isomorphism fixes the common elements of the models. -/
theorem fix_inter (hx : x ∈ M) (hx' : x ∈ N) : f x = x := by
  induction x using ZFSet.inductionOn with
  | _ x ih =>
  by_contra hne
  have hf := h.maps x hx
  have hd := hN.closed 2 _ hf x hx'
  have key {z} (hz : z ∈ x) (hc : z ∈ M ∨ z ∈ N) : z ∈ M ∧ z ∈ N := by
    have h1 := E.code_mem x (hM.sub hx) z hz
    have he := E.decode x (hM.sub hx) z hz
    obtain hc | hc := hc
    · have := hM.closed 1 x hx z hc
      have := h.fix _ h1 this ▸ h.maps _ this
      exact ⟨hc, he ▸ hN.closed 0 x hx' _ this⟩
    · exact ⟨he ▸ hM.closed 0 x hx _ (h.back _ h1 (hN.closed 1 x hx' z hc)), hc⟩
  refine E.diff _ (hN.sub hf) x (hN.sub hx') hne ⟨fun hdf ↦ ?_, fun hdx ↦ ?_⟩
  · obtain ⟨z, hz, he⟩ := h.surj _ hd
    rw [← he] at hdf ⊢
    have hzx := (h.mem_iff z hz x hx).mpr hdf
    rwa [ih z hzx hz (key hzx (.inl hz)).2]
  · have hdM := (key hdx (.inr hd)).1
    rw [← ih _ hdx hdM hd]
    exact (h.mem_iff _ hdM x hx).mp hdx

omit hN in
theorem injOn : ∀ x ∈ M, ∀ y ∈ M, f x = f y → x = y := fun x hx y hy he ↦ by
  by_contra hne
  have hd := hM.closed 2 x hx y hy
  refine E.diff x (hM.sub hx) y (hM.sub hy) hne ?_
  rw [h.mem_iff _ hd x hx, h.mem_iff _ hd y hy, he]

omit hN in
/-- The inverse of an isomorphism is an isomorphism. -/
theorem symm (hg : ∀ y ∈ N, g y ∈ M ∧ f (g y) = y) : Iso E N M g := by
  have hgf (x) (hx : x ∈ M) : g (f x) = x :=
    h.injOn hM _ (hg _ (h.maps x hx)).1 x hx (hg _ (h.maps x hx)).2
  refine ⟨fun y hy ↦ (hg y hy).1, fun x hx ↦ ⟨_, h.maps x hx, hgf x hx⟩, fun x hx y hy ↦ ?_,
    fun n x hx y hy ↦ ?_, fun ξ h1 hξ ↦ ?_, fun ξ h1 hξ ↦ h.fix ξ h1 hξ ▸ h.maps ξ hξ⟩
  · rw [h.mem_iff _ (hg x hx).1 _ (hg y hy).1, (hg x hx).2, (hg y hy).2]
  · have := h.op_eq n _ (hg x hx).1 _ (hg y hy).1
    rw [(hg x hx).2, (hg y hy).2] at this
    rw [← this, hgf _ (hM.closed n _ (hg x hx).1 _ (hg y hy).1)]
  · have hξM := h.back ξ h1 hξ
    conv_lhs => rw [← h.fix ξ h1 hξM]
    exact hgf ξ hξM

omit hN in
/-- There is at most one isomorphism between two models. -/
theorem unique (h' : Iso E M N g) (hx : x ∈ M) : f x = g x := by
  choose! k hk using fun y (hy : y ∈ N) ↦ h'.surj y hy
  have hs := (h.comp (h'.symm hM hk)).fix_inter hM hM hx hx
  have := (hk _ (h.maps x hx)).2
  rw [← this]
  exact congrArg g hs

/-- The image of a model is a model, and the isomorphism restricts to it. -/
theorem image (hX : X ∈ M) (hXm : IsModel E X) : IsModel E (f X) ∧ Iso E X (f X) f := by
  have h0 : f ∅ = ∅ := h.fix ∅ (omega_subset_aleph1In (zfNat_mem_omega 0)) hM.empty_mem
  have hfX := h.maps X hX
  have hc : IsCountableIn V (f X) := by
    rw [← E.countable _ (hN.sub hfX)]
    have := h.op_eq 3 X hX ∅ hM.empty_mem
    rwa [(E.countable X (hM.sub hX)).mpr hXm.countable, h0, eq_comm] at this
  have hXM := hM.subset_of_countable hX hXm.countable
  have hsN := hN.subset_of_countable hfX hc
  have hm (x) (hx : x ∈ X) : f x ∈ f X := (h.mem_iff x (hXM hx) X hX).mp hx
  have hsurj (y) (hy : y ∈ f X) : ∃ x ∈ X, f x = y := by
    obtain ⟨x, hx, rfl⟩ := h.surj y (hsN hy)
    exact ⟨x, (h.mem_iff x hx X hX).mpr hy, rfl⟩
  refine ⟨⟨trans hN.mem hfX, fun y hy ↦ hN.sub (hsN hy), hc, fun n ↦ ?_, fun n a ha b hb ↦ ?_⟩,
    hm, hsurj, fun x hx y hy ↦ h.mem_iff x (hXM hx) y (hXM hy),
    fun n x hx y hy ↦ h.op_eq n x (hXM hx) y (hXM hy), fun ξ h1 hξ ↦ h.fix ξ h1 (hXM hξ),
    fun ξ h1 hξ ↦ ?_⟩
  · rw [← h.fix _ (omega_subset_aleph1In (zfNat_mem_omega n)) (hM.nat n)]
    exact hm _ (hXm.nat n)
  · obtain ⟨x, hx, rfl⟩ := hsurj a ha
    obtain ⟨y, hy, rfl⟩ := hsurj b hb
    rw [← h.op_eq n x (hXM hx) y (hXM hy)]
    exact hm _ (hXm.closed n x hx y hy)
  · obtain ⟨x, hx, he⟩ := hsurj ξ hξ
    have hξM := h.back ξ h1 (hsN hξ)
    rwa [← h.injOn hM x (hXM hx) ξ hξM (he.trans (h.fix ξ h1 hξM).symm)]

omit hM hN in
theorem height_eq : M ∩ aleph1In V = N ∩ aleph1In V := by
  ext ξ
  simp only [ZFSet.mem_inter]
  exact ⟨fun ⟨hξ, h1⟩ ↦ ⟨h.fix ξ h1 hξ ▸ h.maps ξ hξ, h1⟩, fun ⟨hξ, h1⟩ ↦ ⟨h.back ξ h1 hξ, h1⟩⟩

end Iso

/-- The models are isomorphic, by a function of the ground model. -/
def Same (E : Sys V) (M N : ZFSet.{u}) : Prop := 
  ∃ h ∈ V, ZFSet.IsFunc M N h ∧ Iso E M N (apply h)

theorem Same.of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (hM : IsModel E M) (hN : N ∈ V) (h : Iso E M N f) (hf : ∀ x ∈ M, ∀ y ∈ N, P x y ↔ f x = y) :
    Same E M N := by
  obtain ⟨F, hF, hFf, hs⟩ := exists_selector_of_definable hM.mem hN hP
    fun x hx ↦ ⟨f x, h.maps x hx, (hf x hx _ (h.maps x hx)).mpr rfl⟩
  exact ⟨F, hF, hFf, h.congr hM fun x hx ↦
    ((hf x hx _ (apply_mem_codomain hFf hx)).mp (hs x hx)).symm⟩

theorem pair_mem_iff {F : ZFSet.{u}} (hF : ZFSet.IsFunc M N F) (hx : x ∈ M) :
    ZFSet.pair x y ∈ F ↔ apply F x = y := by
  have hf := isFunction_of_isFunc hF
  exact ⟨apply_eq_of_mem hf, fun h ↦ h ▸ pair_apply_mem hf ((dom_eq_of_isFunc hF).symm ▸ hx)⟩

namespace Same

theorem refl (hM : IsModel E M) : Same E M M :=
  .of_definable (P := fun x y ↦ x = y) (by zfdef) hM hM.mem (.refl M) fun _ _ _ _ ↦ Iff.rfl

theorem symm (hM : IsModel E M) (hN : IsModel E N) (h : Same E M N) : Same E N M := by
  obtain ⟨F, hF, hFf, h⟩ := h
  choose! k hk using fun y (hy : y ∈ N) ↦ h.surj y hy
  refine .of_definable (P := fun y x ↦ ZFSet.pair x y ∈ F) (by zfdef) hN hM.mem
    (h.symm hM hk) fun y hy x hx ↦ ?_
  rw [pair_mem_iff hFf hx]
  exact ⟨fun he ↦ h.injOn hM _ (hk y hy).1 x hx ((hk y hy).2.trans he.symm),
    fun he ↦ he ▸ (hk y hy).2⟩

theorem trans (hM : IsModel E M) (hN : IsModel E N) (hK : IsModel E K) (h : Same E M N)
    (h' : Same E N K) : Same E M K := by
  obtain ⟨F, hF, hFf, h⟩ := h
  obtain ⟨G, hG, hGf, h'⟩ := h'
  have := hN.mem
  refine .of_definable (P := fun x z ↦ ∃ y ∈ N, ZFSet.pair x y ∈ F ∧ ZFSet.pair y z ∈ G)
    (by zfdef) hM hK.mem (h.comp h') fun x hx z hz ↦ ?_
  constructor
  · rintro ⟨y, hy, h₁, h₂⟩
    rw [pair_mem_iff hFf hx] at h₁
    subst h₁
    exact (pair_mem_iff hGf hy).mp h₂
  · exact fun he ↦ ⟨_, h.maps x hx, (pair_mem_iff hFf hx).mpr rfl,
      (pair_mem_iff hGf (h.maps x hx)).mpr he⟩

theorem image (hM : IsModel E M) (hN : IsModel E N) {F : ZFSet.{u}}
    (hF : F ∈ V) (hFf : ZFSet.IsFunc M N F) (h : Iso E M N (apply F)) (hX : X ∈ M)
    (hXm : IsModel E X) : Same E X (apply F X) :=
  .of_definable (P := fun x y ↦ ZFSet.pair x y ∈ F) (by zfdef) hXm
    (h.image hM hN hX hXm).1.mem (h.image hM hN hX hXm).2 fun _ hx _ _ ↦
      pair_mem_iff hFf (hM.subset_of_countable hX hXm.countable hx)

end Same

/-! ### The system of models -/

/-- A model with a countable ordinal. -/
@[ext]
structure Elt (E : Sys V) : Type (u + 1) where
  /-- The model. -/
  carrier : ZFSet.{u}
  /-- The ordinal. -/
  point : ZFSet.{u}
  /-- The first component is a model. -/
  isModel : IsModel E carrier
  /-- The second component is a countable ordinal. -/
  point_mem : point ∈ aleph1In V

namespace Elt

variable {a b c d : Elt E}

/-- The elements have isomorphic models and the same ordinal. -/
def Same (a b : Elt E) : Prop := SymmetricSystems.Same E a.carrier b.carrier ∧ a.point = b.point

/-- The first element belongs to the model of the second. -/
def Mem (a b : Elt E) : Prop := a.carrier ∈ b.carrier ∧ a.point ∈ b.carrier

theorem Mem.subset (h : Mem a b) : a.carrier ⊆ b.carrier :=
  b.isModel.subset_of_countable h.1 a.isModel.countable

theorem exists_map (a b x : Elt E) : ∃ y : Elt E, Same a b → Mem x a → y.point = x.point ∧
    ∀ f, Iso E a.carrier b.carrier f → y.carrier = f x.carrier := by
  by_cases h : Same a b ∧ Mem x a
  · obtain ⟨⟨⟨F, hF, -, h⟩, -⟩, hx⟩ := h
    exact ⟨⟨apply F x.carrier, x.point, (h.image a.isModel b.isModel hx.1 x.isModel).1,
      x.point_mem⟩, fun _ _ ↦
      ⟨rfl, fun f hf ↦ h.unique a.isModel hf hx.1⟩⟩
  · exact ⟨x, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

/-- The image of the third element under the isomorphism between the first two. -/
noncomputable def map (a b x : Elt E) : Elt E := (exists_map a b x).choose

theorem map_snd (h : Same a b) (hx : Mem c a) : (map a b c).point = c.point :=
  ((exists_map a b c).choose_spec h hx).1

theorem map_fst (h : Same a b) (hx : Mem c a) (hf : Iso E a.carrier b.carrier f) :
    (map a b c).carrier = f c.carrier :=
  ((exists_map a b c).choose_spec h hx).2 f hf

theorem map_mem (h : Same a b) (hx : Mem c a) : Mem (map a b c) b := by
  obtain ⟨F, -, -, hi⟩ := h.1
  rw [Mem, map_snd h hx, map_fst h hx hi]
  exact ⟨hi.maps _ hx.1, hi.fix _ c.point_mem hx.2 ▸ hi.maps _ hx.2⟩

theorem map_same (h : Same a b) (hx : Mem c a) : Same c (map a b c) := by
  obtain ⟨F, hF, hFf, hi⟩ := h.1
  refine ⟨?_, (map_snd h hx).symm⟩
  rw [map_fst h hx hi]
  exact .image a.isModel b.isModel hF hFf hi hx.1 c.isModel

end Elt

open Elt in
/-- Pairs of a model and a countable ordinal form a `ModelSystem`. -/
noncomputable def Sys.system (E : Sys V) : ModelSystem (Elt E) Ordinal.{u} where
  lev a := (a.carrier ∩ aleph1In V).rank
  mem := Mem
  same := Elt.Same
  map := Elt.map
  inn a b := ZFSet.pair a.point b.point ∈ E.inn
  ok a := ZFSet.pair (a.carrier ∩ aleph1In V) a.point ∈ E.ok
  same_refl a := ⟨.refl a.isModel, rfl⟩
  same_symm h := ⟨h.1.symm (Elt.isModel _) (Elt.isModel _), h.2.symm⟩
  same_trans h h' := ⟨h.1.trans (Elt.isModel _) (Elt.isModel _) (Elt.isModel _) h'.1,
    h.2.trans h'.2⟩
  lev_eq h := by
    obtain ⟨⟨F, -, -, h⟩, -⟩ := h
    rw [h.height_eq]
  lev_lt {X M} h := ZFSet.rank_lt_of_mem (M.isModel.height_mem_of_mem h.1 X.isModel)
  mem_trans h h' := ⟨h'.subset h.1, h'.subset h.2⟩
  map_mem := Elt.map_mem
  map_same := Elt.map_same
  map_mono {M N X Y} h hXY hY := by
    have hX : Mem X M := ⟨hY.subset hXY.1, hY.subset hXY.2⟩
    obtain ⟨F, -, -, hi⟩ := h.1
    refine ⟨?_, ?_⟩
    · rw [map_fst h hX hi, map_fst h hY hi]
      exact (hi.mem_iff _ hX.1 _ hY.1).mp hXY.1
    · rw [map_snd h hX, map_fst h hY hi, ← hi.fix _ X.point_mem hX.2]
      exact (hi.mem_iff _ hX.2 _ hY.1).mp hXY.2
  map_fix {M N X} h hX hX' := by
    obtain ⟨F, -, -, hi⟩ := h.1
    refine Elt.ext ?_ (map_snd h hX)
    rw [map_fst h hX hi]
    exact hi.fix_inter M.isModel N.isModel hX.1 hX'.1
  map_comp {M N K X} h h' hX := by
    obtain ⟨F, -, -, hi⟩ := h.1
    obtain ⟨G, -, -, hi'⟩ := h'.1
    have hc : Elt.Same M K := ⟨h.1.trans M.isModel N.isModel K.isModel h'.1, h.2.trans h'.2⟩
    refine Elt.ext ?_ ?_
    · rw [map_fst h' (Elt.map_mem h hX) hi', map_fst h hX hi, map_fst hc hX (hi.comp hi')]
      rfl
    · rw [map_snd h' (Elt.map_mem h hX), map_snd h hX, map_snd hc hX]
  map_restrict {M N X Y} h hY hX := by
    have hXM : Mem X M := ⟨hY.subset hX.1, hY.subset hX.2⟩
    obtain ⟨F, -, -, hi⟩ := h.1
    have hs := Elt.map_same h hY
    refine Elt.ext ?_ ?_
    · rw [map_fst h hXM hi]
      refine map_fst hs hX ?_
      rw [map_fst h hY hi]
      exact (hi.image M.isModel N.isModel hY.1 Y.isModel).2
    · rw [map_snd h hXM, map_snd hs hX]
  inn_refl M := E.inn_refl _ M.point_mem
  inn_left h hi := h.2 ▸ hi
  inn_right h hi := h.2 ▸ hi
  ok_same {M N} h hok := by
    obtain ⟨⟨F, -, -, hi⟩, he⟩ := h
    rwa [← hi.height_eq, ← he]

end TopologyByExample.SymmetricSystems
