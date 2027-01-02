/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Colors
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Atoms
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyRead
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyStage
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The reals of a moved extension

An outer automorphism of a ccc poset need not preserve the generic extension, but the extension
by the moved filter has the same subsets of countable sets of the ground model. Hence both
extensions have the same reals and the same countable sets of reals, and they have the same
countable closed sets subject to corresponding colour conditions. There is also one function in
the extension which gives every real the labels of its colour.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitModel.TraceFamily

section Extension

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V} {X y : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The moved extension has the same subsets of countable sets of the ground model. -/
theorem Outer.mem_extension_iff (e : Outer P) (hc : HasCCC V P) (hX : X ∈ V)
    (hXc : IsCountableIn V X) (hG : IsGeneric P G) (hy : y ⊆ X) :
    y ∈ genericExtension V P.P (e.fn '' G) ↔ y ∈ genericExtension V P.P G := by
  have h := e.rd_image (X := X) hG.subset (T := P.P) (T' := P.P) fun p _ ↦ e.mem p
  constructor
  · intro hm
    have hm := exists_table hc hX hXc (e.isGeneric hc hG) hm hy
    rw [h] at hm
    exact Rd.mem_extension hG hX hm
  · intro hm
    have hm := exists_table hc hX hXc hG hm hy
    rw [← h] at hm
    exact Rd.mem_extension (e.isGeneric hc hG) hX hm

end Extension

/-! ### Models with the same reals -/

/-- Two models with the same subsets of ω × (ω × 2), and thus with the same sequences of reals. -/
def SameReals (N N' : Set ZFSet.{u}) : Prop :=
  ∀ y, y ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (zfNat 2)) → (y ∈ N ↔ y ∈ N')

namespace SameReals

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {K x : ZFSet.{u}}

omit [TransitiveModel N] [TransitiveModel N'] in
theorem symm (h : SameReals N N') : SameReals N' N := fun y hy ↦ (h y hy).symm

theorem subset_mem (h : SameReals N N') (hx : x ⊆ ZFSet.prod ZFSet.omega (zfNat 2))
    (hm : x ∈ N) : x ∈ N' := by
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  have hw := omega_mem (M := N)
  have hw' := omega_mem (M := N')
  have h2 : zfNat.{u} 2 ∈ N := zfNat_mem 2
  have h2' : zfNat.{u} 2 ∈ N' := zfNat_mem 2
  have hz : ZFSet.prod {∅} x ∈ N' := (h _ fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_singleton.1 ha ▸ h0, hx hb⟩).1
      (prod_mem (singleton_mem (empty_mem N)) hm)
  have he : x = ran (ZFSet.prod {∅} x) := by
    ext z
    rw [mem_ran]
    exact ⟨fun hz ↦ ⟨∅, ZFSet.pair_mem_prod.2 ⟨ZFSet.mem_singleton.2 rfl, hz⟩⟩,
      fun ⟨_, hz⟩ ↦ (ZFSet.pair_mem_prod.1 hz).2⟩
  rw [he]
  exact ran_mem hz

/-- The reals agree. -/
theorem reals (h : SameReals N N') : cantorRealsIn N = cantorRealsIn N' := by
  ext x
  rw [mem_cantorRealsIn, mem_cantorRealsIn]
  exact and_congr_left fun hx ↦ ⟨h.subset_mem hx.1, h.symm.subset_mem hx.1⟩

/-- Countable sets of reals agree. -/
theorem countable_mem (h : SameReals N N') (hK : K ∈ N) (hs : K ⊆ cantorRealsIn N)
    (hc : IsCountableIn N K) : K ∈ N' ∧ IsCountableIn N' K := by
  rcases K.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact ⟨empty_mem N', isCountableIn_empty⟩
  have hw := omega_mem (M := N)
  have hw' := omega_mem (M := N')
  have h2 : zfNat.{u} 2 ∈ N := zfNat_mem 2
  have h2' : zfNat.{u} 2 ∈ N' := zfNat_mem 2
  have hsub (x) (hx : x ∈ K) : x ⊆ ZFSet.prod ZFSet.omega (zfNat 2) :=
    (mem_cantorRealsIn.1 (hs hx)).2.1
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hK hw hx₀ hc
  let Z := ZFSet.pairSep (fun n q ↦ q ∈ apply f n) ZFSet.omega
    (ZFSet.prod ZFSet.omega (zfNat 2))
  have hZs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (zfNat 2)) := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨ha, hb⟩
  have hZ : Z ∈ N' := (h Z hZs).1 (pairSep_mem (by zfdef) hw (prod_mem hw h2))
  have hval (n) (hn : n ∈ ZFSet.omega) (q) : ZFSet.pair n q ∈ Z ↔ q ∈ apply f n := by
    rw [pair_mem_pairSep]
    exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨hn, hsub _ (apply_mem_codomain hff hn) h, h⟩⟩
  let Q (n x : ZFSet.{u}) := ∀ q ∈ ZFSet.prod ZFSet.omega (zfNat.{u} 2), q ∈ x ↔ ZFSet.pair n q ∈ Z
  have hQ : Definable2 N' Q := by unfold Q; zfdef
  have hKx (x) : x ∈ K ↔ x ∈ cantorRealsIn N' ∧ ∃ n ∈ ZFSet.omega, Q n x := by
    constructor
    · intro hx
      obtain ⟨n, hn, hnx⟩ := hfs x hx
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hnx
      exact ⟨h.reals ▸ hs hx, n, hn, fun q _ ↦ (hval n hn q).symm⟩
    · rintro ⟨hx, n, hn, hq⟩
      have hx' := (mem_cantorRealsIn.1 hx).2.1
      have hfn := apply_mem_codomain hff hn
      rw [show x = apply f n from ZFSet.ext fun q ↦ ⟨fun hqx ↦ (hval n hn q).1
        ((hq q (hx' hqx)).1 hqx), fun hqx ↦ (hq q (hsub _ hfn hqx)).2 ((hval n hn q).2 hqx)⟩]
      exact hfn
  have hKN : K ∈ N' := by
    rw [show K = ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, Q n x) (cantorRealsIn N') from
      ZFSet.ext fun x ↦ by rw [hKx, ZFSet.mem_sep]]
    exact sep_mem_of_definable (by zfdef [hQ]) cantorRealsIn_mem
  refine ⟨hKN, isCountableIn_of_injective hKN hw' isCountableIn_omega hQ
    (fun x hx ↦ ((hKx x).1 hx).2) fun n _ x hx y hy h₁ h₂ ↦ ZFSet.ext fun q ↦ ?_⟩
  exact ⟨fun hq ↦ (h₂ q (hsub x hx hq)).2 ((h₁ q (hsub x hx hq)).1 hq),
    fun hq ↦ (h₁ q (hsub y hy hq)).2 ((h₂ q (hsub y hy hq)).1 hq)⟩

/-- Closedness agrees. -/
theorem closed_iff (h : SameReals N N') : Closed N K ↔ Closed N' K := by
  unfold Closed
  rw [h.reals]

variable {C C' a : ZFSet.{u}} {g : Equiv.Perm ZFSet.{u}}

theorem mapset_injective (g : Equiv.Perm ZFSet.{u}) : Function.Injective (mapset g) := by
  intro x y he
  ext z
  have h := ZFSet.ext_iff.1 he (g z)
  rw [mem_mapset, mem_mapset] at h
  exact ⟨fun hz ↦ by
      obtain ⟨w, hw, e⟩ := h.1 ⟨z, hz, rfl⟩
      exact g.injective e ▸ hw,
    fun hz ↦ by
      obtain ⟨w, hw, e⟩ := h.2 ⟨z, hz, rfl⟩
      exact g.injective e ▸ hw⟩

/-- The families of countable closed sets with corresponding colour conditions agree. -/
theorem family_eq (h : SameReals N N') (hC : C ∈ N) (hC' : C' ∈ N') (ha : a ∈ N)
    (ha' : g a ∈ N')
    (hcol : ∀ x ∈ cantorRealsIn N, apply C' x = mapset g (apply C x)) :
    family N' (cantorRealsIn N') (allowed N' (cantorRealsIn N') C' (g a)) =
      family N (cantorRealsIn N) (allowed N (cantorRealsIn N) C a) := by
  have hcolors (K : ZFSet.{u}) : Colors (cantorRealsIn N') C' (g a) K ↔
      Colors (cantorRealsIn N) C a K := by
    unfold Colors
    rw [← h.reals]
    refine and_congr ?_ (iff_of_eq (congrArg Set.Finite (Set.ext fun x ↦ ?_)))
    · rw [show apply C' '' {x | x ∈ K ∧ x ∈ cantorRealsIn N} =
          mapset g '' (apply C '' {x | x ∈ K ∧ x ∈ cantorRealsIn N}) by
        rw [Set.image_image]
        exact Set.image_congr fun x hx ↦ hcol x hx.2]
      exact Set.finite_image_iff (mapset_injective g).injOn
    · refine and_congr_right fun _ ↦ and_congr_right fun hx ↦ not_congr ?_
      rw [hcol x hx, mem_mapset]
      exact ⟨fun ⟨b, hb, he⟩ ↦ g.injective he ▸ hb, fun hb ↦ ⟨a, hb, rfl⟩⟩
  ext K
  rw [family_iff cantorRealsIn_mem hC' ha', family_iff cantorRealsIn_mem hC ha, hcolors,
    ← h.closed_iff]
  constructor
  · rintro ⟨⟨hm, hs⟩, hc, hr⟩
    obtain ⟨hm', hc'⟩ := h.symm.countable_mem hm hs hc
    exact ⟨⟨hm', h.reals ▸ hs⟩, hc', hr⟩
  · rintro ⟨⟨hm, hs⟩, hc, hr⟩
    obtain ⟨hm', hc'⟩ := h.countable_mem hm hs hc
    exact ⟨⟨hm', h.reals ▸ hs⟩, hc', hr⟩

end SameReals

/-! ### The colouring function -/

namespace Supported

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P : ForcingPoset V}
  {S : Supported D P} {X E C C' k x g : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The function C gives each member of E the labels of its colours. -/
def IsColoring (S : Supported D P) (X : ZFSet.{u}) (G : Set ZFSet.{u}) (E C : ZFSet.{u}) : Prop :=
  ∀ x ∈ E, ∀ a, a ∈ apply C x ↔ ∃ k ∈ D.I, x ∈ S.color X G k ∧ a ∈ D.active k

/-- A model containing the ground model and the generic filter has the colouring function on
each of its sets. -/
theorem exists_coloring (hX : X ∈ V) (hG : G ⊆ P.P) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hVN : V ⊆ N) (hg : g ∈ N) (hgG : ∀ p ∈ P.P, p ∈ g ↔ p ∈ G) (hE : E ∈ N) :
    ∃ C ∈ N, S.IsColoring X G E C := by
  have hP := P.P_mem
  have hI := D.memI
  have hL := D.memL
  have hR := D.memR
  have hA := D.memA
  have hdm : Definable2 V fun l x ↦ x ∈ D.memIndices l := by
    have he : (fun l x ↦ x ∈ D.memIndices l) =
        fun l x : ZFSet.{u} ↦ x ∈ D.I ∧ ZFSet.pair l x ∈ D.R := by
      funext l x
      exact propext D.mem_memIndices
    rw [he]
    zfdef
  have hdo : Definable2 V fun l x ↦ x ∈ own D l := by
    have he : (fun l x ↦ x ∈ own D l) =
        fun l x : ZFSet.{u} ↦ x = l ∨ x ∈ D.memIndices l := by
      funext l x
      exact propext ZFSet.mem_insert_iff
    rw [he]
    zfdef [hdm]
  have hfam {F : ZFSet.{u} → ZFSet.{u}} (hF : Definable2 V fun l x ↦ x ∈ F l) :
      ∃ K ∈ V, ∀ l ∈ D.I, sectionIn K P.P l = S.on (F l) (D.active l) := by
    refine ⟨ZFSet.pairSep (fun l p ↦ (∀ x ∈ D.I, x ∈ S.idx p → x ∈ F l) ∧
      ∀ a ∈ D.L, a ∈ S.lab p → ZFSet.pair l a ∈ D.A) D.I P.P,
      pairSep_mem (by zfdef [S.def_idx, S.def_lab, hF]) hI hP, fun l hl ↦ ?_⟩
    ext p
    rw [mem_sectionIn, pair_mem_pairSep, S.mem_on]
    constructor
    · rintro ⟨hp, -, -, h₁, h₂⟩
      exact ⟨hp, fun x hx ↦ h₁ x (S.idx_sub p hp hx) hx, fun a ha ↦
        D.mem_active.2 ⟨S.lab_sub p hp ha, h₂ a (S.lab_sub p hp ha) ha⟩⟩
    · rintro ⟨hp, h₁, h₂⟩
      exact ⟨hp, hl, hp, fun x _ hx ↦ h₁ hx, fun a _ ha ↦ (D.mem_active.1 (h₂ ha)).2⟩
  obtain ⟨K₁, hK₁, he₁⟩ := hfam hdo
  obtain ⟨K₂, hK₂, he₂⟩ := hfam hdm
  obtain ⟨Z₁, hZ₁, hm₁⟩ := exists_reads (P := P) hVN hX hI hK₁ hg hG fun _ _ p hp _ ↦ hgG p hp
  obtain ⟨Z₂, hZ₂, hm₂⟩ := exists_reads (P := P) hVN hX hI hK₂ hg hG fun _ _ p hp _ ↦ hgG p hp
  have hZ (l y) : ZFSet.pair l y ∈ Z₁ \ Z₂ ↔ l ∈ D.I ∧ y ∈ S.color X G l := by
    rw [ZFSet.mem_sdiff, hm₁, hm₂]
    by_cases hl : l ∈ D.I
    · rw [he₁ l hl, he₂ l hl, and_iff_right hl, and_iff_right hl, and_iff_right hl]
      rfl
    · exact iff_of_false (fun h ↦ hl h.1.1) fun h ↦ hl h.1
  have hZN := sdiff_mem hZ₁ hZ₂
  have hIN := hVN hI
  have hLN := hVN hL
  have hAN := hVN hA
  obtain ⟨C, hC, hCf, hCs⟩ := exists_selector_of_definable (M := N) hE (powersetIn_mem hLN)
    (P := fun x s ↦ ∀ a ∈ D.L, a ∈ s ↔
      ∃ k ∈ D.I, ZFSet.pair k x ∈ Z₁ \ Z₂ ∧ ZFSet.pair k a ∈ D.A) (by zfdef) (by
    intro x hx
    have hxN := trans hE hx
    refine ⟨ZFSet.sep (fun a ↦ ∃ k ∈ D.I, ZFSet.pair k x ∈ Z₁ \ Z₂ ∧ ZFSet.pair k a ∈ D.A) D.L,
      (mem_powersetIn hLN).2 ⟨sep_mem_of_definable (by zfdef) hLN, ZFSet.sep_subset⟩,
      fun a ha ↦ ?_⟩
    rw [ZFSet.mem_sep, and_iff_right ha])
  refine ⟨C, hC, fun x hx a ↦ ?_⟩
  constructor
  · intro ha
    have haL := ((mem_powersetIn hLN).1 (apply_mem_codomain hCf hx)).2 ha
    obtain ⟨k, hk, hz, hka⟩ := (hCs x hx a haL).1 ha
    exact ⟨k, hk, ((hZ k x).1 hz).2, D.mem_active.2 ⟨haL, hka⟩⟩
  · rintro ⟨k, hk, hxk, hka⟩
    obtain ⟨haL, hka⟩ := D.mem_active.1 hka
    exact (hCs x hx a haL).2 ⟨k, hk, (hZ k x).2 ⟨hk, hxk⟩, hka⟩

/-- A member of colour k gets the labels of k. -/
theorem IsColoring.eq_active (hC : S.IsColoring X G E C) (h : Movable D) (hc : HasCCC V P)
    (hX : X ∈ V) (hG : IsGeneric P G) (hx : x ∈ E) (hk : k ∈ D.I) (hxk : x ∈ S.color X G k) :
    apply C x = D.active k := by
  ext a
  rw [hC x hx]
  constructor
  · rintro ⟨l, hl, hxl, ha⟩
    by_cases hkl : k = l
    · exact hkl ▸ ha
    · exact (Set.disjoint_left.1 (color_disjoint h hc hX hG hk hl hkl) hxk hxl).elim
  · exact fun ha ↦ ⟨k, hk, hxk, ha⟩

/-- Each value of the colouring function is empty or the set of labels of an index. -/
theorem IsColoring.cases (hC : S.IsColoring X G E C) (h : Movable D) (hc : HasCCC V P)
    (hX : X ∈ V) (hG : IsGeneric P G) (hx : x ∈ E) :
    apply C x = ∅ ∨ ∃ k ∈ D.I, apply C x = D.active k := by
  by_cases hk : ∃ k ∈ D.I, x ∈ S.color X G k
  · obtain ⟨k, hk, hxk⟩ := hk
    exact .inr ⟨k, hk, hC.eq_active h hc hX hG hx hk hxk⟩
  · refine .inl ((ZFSet.eq_empty _).2 fun a ha ↦ ?_)
    obtain ⟨k, hk', hxk, -⟩ := (hC x hx a).1 ha
    exact hk ⟨k, hk', hxk⟩

/-- The colouring function of the moved extension uses the moved labels. -/
theorem IsColoring.image (e : Memory.Aut D) (hG : G ⊆ P.P) (hC : S.IsColoring X G E C)
    (hC' : S.IsColoring X ((S.act e).fn '' G) E C') (hx : x ∈ E) :
    apply C' x = mapset e.b (apply C x) := by
  ext a
  rw [hC' x hx, mem_mapset]
  constructor
  · rintro ⟨k', hk', hxk, ha⟩
    obtain ⟨k, rfl⟩ := e.i.surjective k'
    obtain ⟨b, rfl⟩ := e.b.surjective a
    have hk := (e.i_mem k).1 hk'
    have hb := (e.b_mem b).1 (D.mem_active.1 ha).1
    exact ⟨b, (hC x hx b).2 ⟨k, hk, S.color_image e hG hk ▸ hxk, (active_image e hk hb).1 ha⟩, rfl⟩
  · rintro ⟨b, hb, rfl⟩
    obtain ⟨k, hk, hxk, ha⟩ := (hC x hx b).1 hb
    exact ⟨e.i k, (e.i_mem k).2 hk, (S.color_image e hG hk).symm ▸ hxk,
      (active_image e hk (D.mem_active.1 ha).1).2 ha⟩

end Supported

section Model

variable {M : CTM.{u}} {D : Memory M.carrier} {P : ForcingPoset M.carrier} {S : Supported D P}
  {a C C' : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The extension by a generic filter and the extension by the moved filter have the same
reals. -/
theorem Outer.sameReals (e : Outer P) (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    (hG' : IsGeneric P (e.fn '' G)) :
    SameReals (M.extend P hG).carrier (M.extend P hG').carrier := fun y hy ↦ by
  have hw := omega_mem (M := M.carrier)
  have h2 : zfNat.{u} 2 ∈ M.carrier := zfNat_mem 2
  exact (e.mem_extension_iff hc (prod_mem hw (prod_mem hw h2)) (isCountableIn_prod hw
    (prod_mem hw h2) isCountableIn_omega (isCountableIn_prod hw h2 isCountableIn_omega
      (isCountableIn_zfNat 2))) hG hy).symm

/-- The promises at a moved label in the moved extension are those at the label in the original
extension. -/
theorem Supported.family_image (e : Memory.Aut D) (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    (hG' : IsGeneric P ((S.act e).fn '' G)) (ha : a ∈ D.L)
    {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hN : N = (M.extend P hG).carrier) (hN' : N' = (M.extend P hG').carrier)
    {X : ZFSet.{u}} (hC : C ∈ N) (hC' : C' ∈ N')
    (hcol : S.IsColoring X G (cantorRealsIn N) C)
    (hcol' : S.IsColoring X ((S.act e).fn '' G) (cantorRealsIn N') C') :
    family N' (cantorRealsIn N') (allowed N' (cantorRealsIn N') C' (e.b a)) =
      family N (cantorRealsIn N) (allowed N (cantorRealsIn N) C a) := by
  have h : SameReals N N' := by
    rw [hN, hN']
    exact (S.act e).sameReals hc hG hG'
  have hb := (e.b_mem a).2 ha
  refine h.family_eq hC hC' ?_ ?_ fun x hx ↦ IsColoring.image e hG.subset hcol
    (fun y hy ↦ hcol' y (h.reals ▸ hy)) hx
  · rw [hN]
    exact subset_genericExtension _ hG.one_mem (trans D.memL ha)
  · rw [hN']
    exact subset_genericExtension _ hG'.one_mem (trans D.memL hb)

end Model

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
