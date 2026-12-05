import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_33
import Engelking.Ch5.S5_3.I5_3_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-theorem-5-1-33-proofs (cited: Exercise 5.1.C(b)). Collectionwise normality is
preserved by closed mappings onto a space. -/
def Cited.collectionwiseNormal_of_closedMapping.{v} : Prop :=
  ∀ (X Y : Type v) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsClosedMapping f → Function.Surjective f → IsCollectionwiseNormal X → IsCollectionwiseNormal Y

/-- Engelking 5.3.D.remark-theorem-5-1-33-proofs (cited: Theorem 5.1.33). Paracompactness is preserved by closed
mappings onto a space. This is Theorem 5.1.33 itself. The remark also says that this theorem has a second proof,
obtained by modifying the proof of the invariance of weak paracompactness as in Exercise 5.3.E. That is a claim
about the existence of a proof, which is not expressed here, so this declaration records only the theorem. -/
def Cited.isParacompact_of_closedMapping.{v} : Prop :=
  ∀ (X Y : Type v) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsClosedMapping f → Function.Surjective f → IsParacompact X → IsParacompact Y

/-- Helper: a continuous closed surjection from a normal space onto `Y` makes `Y` normal. Given disjoint
closed `s, t ⊆ Y`, separate their preimages in `X`, and push the complements of the separating open sets
forward as complements of closed images. -/
private theorem normalSpace_of_closedMap_surj {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hcont : Continuous f) (hc : IsClosedMap f) (hs : Function.Surjective f)
    [NormalSpace X] : NormalSpace Y := by
  refine ⟨fun s t hsc htc hd => ?_⟩
  obtain ⟨U, V, hU, hV, hsU, htV, hUV⟩ :=
    NormalSpace.normal (f ⁻¹' s) (f ⁻¹' t) (hsc.preimage hcont) (htc.preimage hcont) (hd.preimage f)
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, isOpen_compl_iff.2 (hc _ hU.isClosed_compl),
    isOpen_compl_iff.2 (hc _ hV.isClosed_compl), ?_, ?_, ?_⟩
  · intro y hy hyf
    obtain ⟨x, hxU, rfl⟩ := hyf
    exact hxU (hsU hy)
  · intro y hy hyf
    obtain ⟨x, hxV, rfl⟩ := hyf
    exact hxV (htV hy)
  · rw [Set.disjoint_left]
    intro y hy1 hy2
    obtain ⟨x, rfl⟩ := hs y
    by_cases hxU : x ∈ U
    · exact hy2 ⟨x, fun hxV => Set.disjoint_left.1 hUV hxU hxV, rfl⟩
    · exact hy1 ⟨x, hxU, rfl⟩

/-- Engelking 5.3.D.remark-theorem-5-1-33-proofs. The remark's first claim: combining the invariance of weak
paracompactness under closed mappings (Theorem 5.3.7), the Michael-Nagami theorem (Theorem 5.3.3), and the invariance
of collectionwise normality (Exercise 5.1.C(b)) gives a further proof that paracompactness is invariant under closed
mappings. The hypotheses `hWorrell`, `hMN` and `hCN` stand for Theorem 5.3.7, Theorem 5.3.3 and
Theorem 5.1.18 (paracompact spaces are collectionwise normal), which are other items and are not imported here.
No Hausdorff hypothesis on `Y` is assumed, as in the book. The Hausdorff property that `hWorrell` and `hMN` need
follows from the setting: `X` is Hausdorff, since it is paracompact, hence normal; a closed continuous surjective
image of a normal space is normal, and `Y` is `T₁` since its points are closed images of closed sets. -/
theorem isParacompact_of_closedMapping_via_weakly_paracompact
    (hCWN : Cited.collectionwiseNormal_of_closedMapping.{u})
    (hWorrell : ∀ (A B : Type u) [TopologicalSpace A] [TopologicalSpace B] (g : A → B),
      IsClosedMapping g → Function.Surjective g → IsWeaklyParacompact A → T2Space B →
        IsWeaklyParacompact B)
    (hMN : ∀ (Z : Type u) [TopologicalSpace Z], IsWeaklyParacompact Z → IsCollectionwiseNormal Z →
      IsParacompact Z)
    (hCN : ∀ (Z : Type u) [TopologicalSpace Z], IsParacompact Z → IsCollectionwiseNormal Z)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedMapping f) (hfs : Function.Surjective f) (hX : IsParacompact X) :
    IsParacompact Y := by
  have hcont : Continuous f := (isClosedMapping_iff.1 hf).1
  have hfc : IsClosedMap f := (isClosedMapping_iff.1 hf).2
  have hXT2 : T2Space X := (isParacompact_iff.1 hX).1
  have hXP : ParacompactSpace X := (isParacompact_iff.1 hX).2
  have := hXT2
  have := hXP
  -- X is normal, since it is paracompact and Hausdorff.
  have hXN : NormalSpace X := inferInstance
  -- Y is T1: each point is the image of a point of X, which is closed.
  have hYT1 : T1Space Y := ⟨fun y => by
    obtain ⟨x, rfl⟩ := hfs y
    have h := hfc _ (isClosed_singleton (x := x))
    rwa [Set.image_singleton] at h⟩
  have := hYT1
  -- Y is normal, hence T4, hence Hausdorff.
  have : NormalSpace Y := normalSpace_of_closedMap_surj hcont hfc hfs
  have : T4Space Y := ⟨⟩
  have hYT2 : T2Space Y := inferInstance
  have hXw : IsWeaklyParacompact X := hX.isWeaklyParacompact
  have hXc : IsCollectionwiseNormal X := hCN X hX
  have hYw : IsWeaklyParacompact Y := hWorrell X Y f (isClosedMapping_iff.2 ⟨hcont, hfc⟩) hfs hXw hYT2
  have hYc : IsCollectionwiseNormal Y := hCWN X Y f hf hfs hXc
  exact hMN Y hYw hYc

end Engelking
