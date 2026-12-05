import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_1
import Engelking.Ch3.S3_10.I3_10_11

open Set Topology

namespace Engelking

universe u

/-- Helper (k-space property, closed form). In a k-space `Y`, a set `F` is closed as soon as
`F ∩ L` is relatively closed in every compact `L ⊆ Y`. The proof pulls the complement back along the
locally compact witness of the quotient description of `Y`, as in the proof of the open form. -/
private theorem isClosed_of_isKSpace_helper {Y : Type u} [TopologicalSpace Y] (hY : IsKSpace Y)
    (F : Set Y) (hF : ∀ L : Set Y, IsCompact L → IsClosed (Subtype.val ⁻¹' F : Set ↥L)) :
    IsClosed F := by
  rw [← isOpen_compl_iff]
  have hA : ∀ L : Set Y, IsCompact L → IsOpen (Subtype.val ⁻¹' Fᶜ : Set ↥L) := by
    intro L hL
    rw [Set.preimage_compl]
    exact (hF L hL).isOpen_compl
  obtain ⟨_, Z, _, g, hZ, hg⟩ := hY
  obtain ⟨hgc, hgq⟩ := isQuotientMapping_iff.1 hg
  apply hgq.isCoinducing.isOpen_preimage.1
  refine isOpen_iff_forall_mem_open.2 fun z hz => ?_
  obtain ⟨U, ⟨hUo, hzU⟩, hc⟩ := hZ z
  have hCc : IsCompact (closure U) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  have hC : IsOpen (Subtype.val ⁻¹' (g ⁻¹' Fᶜ) : Set ↥(closure U)) := by
    have hL := hA (g '' closure U) (hCc.image hgc)
    have hφ : Continuous (fun c : ↥(closure U) => (⟨g c, mem_image_of_mem g c.2⟩ : ↥(g '' closure U))) :=
      (hgc.comp continuous_subtype_val).subtype_mk _
    exact hL.preimage hφ
  obtain ⟨t, ht, htV⟩ := isOpen_induced_iff.1 hC
  have h1 : ∀ w (hw : w ∈ closure U), w ∈ t ↔ w ∈ g ⁻¹' Fᶜ :=
    fun w hw => Set.ext_iff.1 htV ⟨w, hw⟩
  exact ⟨t ∩ U, fun w hw => (h1 w (subset_closure hw.2)).1 hw.1, ht.inter hUo,
    (h1 z (subset_closure hzU)).2 hz, hzU⟩

/-- Helper: restricting a locally finite indexed family to a subfamily keeps it locally finite. -/
private theorem locallyFiniteFamily_subtype_helper {X : Type*} [TopologicalSpace X] {S : Type*}
    (A : S → Set X) (hA : LocallyFiniteFamily A) (S₀ : Set S) :
    LocallyFiniteFamily (fun s : S₀ => A s) := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hA x
  exact ⟨U, hU, (hfin.preimage (fun a _ b _ h => Subtype.ext h)).subset fun s hs => hs⟩

/-- Helper: a family whose members are contained in a locally finite family is locally finite. -/
private theorem locallyFiniteFamily_of_subset_helper {X : Type*} [TopologicalSpace X] {S : Type*}
    (A C : S → Set X) (hsub : ∀ s, A s ⊆ C s) (hC : LocallyFiniteFamily C) :
    LocallyFiniteFamily A := by
  intro x
  obtain ⟨U, hU, hfin⟩ := hC x
  exact ⟨U, hU, hfin.subset fun s hs => hs.mono (inter_subset_inter_right _ (hsub s))⟩

/-- Helper (the book's use of Theorem 3.7.1 and Lemma 3.10.11). Let `Z ⊆ Y` be compact and let
`{A_s × B_s}` be locally finite in `X × Y`, with `X` Hausdorff. If each `closure (B s)` meets `Z`
for `s` in the index set `S₀`, then `{A_s}_{s ∈ S₀}` is locally finite. The family
`{A_s × (Z ∩ closure B_s)}` is locally finite in `Z × X`; projecting along the compact factor `Z`
(a perfect mapping, Theorem 3.7.1) and applying Lemma 3.10.11 gives the claim. -/
private theorem locallyFinite_fst_of_compact_helper {S : Type*} {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] [T2Space Y]
    (A : S → Set X) (B : S → Set Y) (hloc : LocallyFiniteFamily (fun s => A s ×ˢ B s))
    (Z : Set Y) (hZ : IsCompact Z) (S₀ : Set S)
    (hS₀ : ∀ s ∈ S₀, (Z ∩ closure (B s)).Nonempty) :
    LocallyFiniteFamily (fun s : S₀ => A s) := by
  have hZc : IsCompactSpace ↥Z := isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hZ⟩
  have hP : IsPerfectMapping (Prod.snd : ↥Z × X → X) :=
    isPerfectMapping_snd_of_isCompactSpace hZc ‹T2Space X›
  have hC : LocallyFiniteFamily
      (fun s : S₀ => (Subtype.val ⁻¹' closure (B s.1) : Set ↥Z) ×ˢ A s.1) := by
    rintro ⟨z, x⟩
    obtain ⟨W, hW, hWfin⟩ := hloc (x, z.1)
    obtain ⟨u, v, hu, hv, hxu, hzv, huv⟩ := isOpen_prod_iff.1 hW.1 x z.1 hW.2
    refine ⟨(Subtype.val ⁻¹' v : Set ↥Z) ×ˢ u,
      ⟨(hv.preimage continuous_subtype_val).prod hu, hzv, hxu⟩, ?_⟩
    refine (hWfin.preimage (fun a _ b _ h => Subtype.ext h)).subset ?_
    rintro s ⟨⟨z', a⟩, ⟨hz'v, hau⟩, hz'cl, haA⟩
    obtain ⟨b, hbv, hbB⟩ := mem_closure_iff.1 hz'cl v hv hz'v
    exact ⟨(a, b), huv ⟨hau, hbv⟩, haA, hbB⟩
  have heq : (fun s : S₀ => Prod.snd '' ((Subtype.val ⁻¹' closure (B s.1) : Set ↥Z) ×ˢ A s.1))
      = fun s : S₀ => A s.1 := by
    funext s
    ext a
    constructor
    · rintro ⟨⟨z, a'⟩, ⟨_, ha'⟩, rfl⟩
      exact ha'
    · intro ha
      obtain ⟨z, hzZ, hzcl⟩ := hS₀ s.1 s.2
      exact ⟨(⟨z, hzZ⟩, a), ⟨hzcl, ha⟩, rfl⟩
  have himg := locallyFiniteFamily_image_of_isPerfectMapping hP hC
  rw [heq] at himg
  exact himg

/-- Engelking 3.10.12. Let `{A_s × B_s}_{s ∈ S}`, where `|S| ≥ ℵ₀`, be a locally finite family of
non-empty subsets of `X × Y`, where `X` is a Hausdorff space and `Y` is a `k`-space. Then there is an
infinite `S₀ ⊆ S` such that `{A_s}_{s ∈ S₀}` is locally finite, or `{B_s}_{s ∈ S₀}` is locally
finite. -/
theorem exists_infinite_locallyFinite_fst_or_snd_of_locallyFinite_prod
    {S : Type*} {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] (hY : IsKSpace Y) (hS : Cardinal.aleph0 ≤ Cardinal.mk S)
    (A : S → Set X) (B : S → Set Y) (hne : ∀ s, (A s ×ˢ B s).Nonempty)
    (hloc : LocallyFiniteFamily (fun s => A s ×ˢ B s)) :
    ∃ S₀ : Set S, S₀.Infinite ∧
      (LocallyFiniteFamily (fun s : S₀ => A s) ∨ LocallyFiniteFamily (fun s : S₀ => B s)) := by
  -- Non-emptiness of the members is not needed for the argument below.
  have _hneUnused := hne
  have hYT2 : T2Space Y := hY.1
  by_cases hcl : LocallyFiniteFamily (fun s => closure (B s))
  · -- The closures of the `B_s` are locally finite: take `S₀ = S`.
    have hinfS : Infinite S := Cardinal.infinite_iff.2 hS
    refine ⟨Set.univ, Set.infinite_univ, Or.inr ?_⟩
    have hB : LocallyFiniteFamily B :=
      locallyFiniteFamily_of_subset_helper B (fun s => closure (B s))
        (fun s => subset_closure) hcl
    exact locallyFiniteFamily_subtype_helper B hB Set.univ
  · -- Some point `y` has every neighbourhood meeting `B_s` for infinitely many `s`.
    have hy : ∃ y : Y, ∀ U : Set Y, IsOpen U → y ∈ U →
        {s | (U ∩ closure (B s)).Nonempty}.Infinite := by
      by_contra hcon
      apply hcl
      intro y
      by_contra hnb
      apply hcon
      refine ⟨y, fun U hU hyU => ?_⟩
      intro hfin
      apply hnb
      exact ⟨U, ⟨hU, hyU⟩, hfin⟩
    obtain ⟨y, hyinf⟩ := hy
    by_cases hfinSy : {s | y ∈ closure (B s)}.Finite
    · -- `S(y)` is finite. Let `B = ⋃ {closure B_s : s ∉ S(y)}`; it is not closed.
      set T : Set S := {s | y ∉ closure (B s)} with hT
      set Bset : Set Y := ⋃ s ∈ T, closure (B s) with hBset
      have hyB : y ∈ closure Bset := by
        rw [mem_closure_iff]
        intro U hU hyU
        obtain ⟨s, hsU, hsT⟩ : ∃ s, (U ∩ closure (B s)).Nonempty ∧ s ∈ T := by
          by_contra hcon
          push Not at hcon
          apply hyinf U hU hyU
          exact hfinSy.subset fun s hs => by_contra fun hn => hcon s hs hn
        obtain ⟨p, hpU, hpcl⟩ := hsU
        exact ⟨p, hpU, mem_biUnion hsT hpcl⟩
      have hyNotB : y ∉ Bset := by
        intro hyb
        obtain ⟨s, hsT, hys⟩ := mem_iUnion₂.1 hyb
        exact hsT hys
      have hnotclosed : ¬ IsClosed Bset := by
        intro hc
        apply hyNotB
        rw [hc.closure_eq] at hyB
        exact hyB
      obtain ⟨Z, hZc, hZnc⟩ : ∃ Z : Set Y, IsCompact Z ∧
          ¬ IsClosed (Subtype.val ⁻¹' Bset : Set ↥Z) := by
        by_contra hcon
        push Not at hcon
        exact hnotclosed (isClosed_of_isKSpace_helper hY Bset fun L hL => by
          by_contra hn
          exact hn (hcon L hL))
      set S₀ : Set S := {s | s ∈ T ∧ (Z ∩ closure (B s)).Nonempty} with hS₀def
      have hS₀inf : S₀.Infinite := by
        intro hfinS₀
        apply hZnc
        have heq : (Subtype.val ⁻¹' Bset : Set ↥Z) = ⋃ s ∈ S₀, (Subtype.val ⁻¹' closure (B s) : Set ↥Z) := by
          ext z
          simp only [Set.mem_preimage, hBset, mem_iUnion₂]
          constructor
          · rintro ⟨s, hsT, hzs⟩
            exact ⟨s, ⟨hsT, ⟨z.1, z.2, hzs⟩⟩, hzs⟩
          · rintro ⟨s, ⟨hsT, _⟩, hzs⟩
            exact ⟨s, hsT, hzs⟩
        rw [heq]
        exact hfinS₀.isClosed_biUnion fun s _ => isClosed_closure.preimage continuous_subtype_val
      refine ⟨S₀, hS₀inf, Or.inl ?_⟩
      exact locallyFinite_fst_of_compact_helper A B hloc Z hZc S₀ fun s hs => hs.2
    · -- `S(y)` is infinite: take `Z = {y}` and `S₀ = S(y)`.
      refine ⟨{s | y ∈ closure (B s)}, hfinSy, Or.inl ?_⟩
      refine locallyFinite_fst_of_compact_helper A B hloc {y} isCompact_singleton _ fun s hs => ?_
      exact ⟨y, rfl, hs⟩

end Engelking
