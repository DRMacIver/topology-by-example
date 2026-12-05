import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_13
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.11 (helper). Over a fibre of a perfect mapping, a locally finite family has an
open neighbourhood of the fibre meeting only finitely many members. The fibre is compact, so finitely
many of the local neighbourhoods already cover it, and their union is the required set. -/
private theorem exists_open_fibre_finite_meets {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {S : Type*} {f : X → Y} (hf : IsPerfectMapping f) {A : S → Set X}
    (hA : LocallyFiniteFamily A) (y : Y) :
    ∃ U : Set X, IsOpen U ∧ f ⁻¹' {y} ⊆ U ∧ {s | (U ∩ A s).Nonempty}.Finite := by
  choose W hW hWfin using (hA : ∀ x : X, ∃ U, IsNbhd x U ∧ {s | (U ∩ A s).Nonempty}.Finite)
  have hcpt : IsCompact (f ⁻¹' {y}) := hf.2.2 y
  obtain ⟨t, -, htcov⟩ :=
    hcpt.elim_nhds_subcover W (fun x _ => (hW x).1.mem_nhds (hW x).2)
  refine ⟨⋃ x ∈ t, W x, isOpen_biUnion fun x _ => (hW x).1, htcov, ?_⟩
  refine ((Finset.finite_toSet t).biUnion fun x _ => hWfin x).subset ?_
  rintro s ⟨z, hzU, hzA⟩
  obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 hzU
  exact mem_iUnion₂.2 ⟨x, hxt, ⟨z, hzx, hzA⟩⟩

/-- Engelking 3.10.11. If `f : X → Y` is a perfect mapping, then the image under `f` of a locally
finite indexed family of subsets of `X` is again a locally finite indexed family in `Y`. The family
is indexed by an arbitrary type `S`, and the local finiteness of the images is counted by index (D1). -/
theorem locallyFiniteFamily_image_of_isPerfectMapping
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {S : Type*} {f : X → Y} (hf : IsPerfectMapping f) {A : S → Set X}
    (hA : LocallyFiniteFamily A) :
    LocallyFiniteFamily (fun s => f '' A s) := by
  intro y
  obtain ⟨U, hUo, hfib, hUfin⟩ := exists_open_fibre_finite_meets hf hA y
  obtain ⟨V, hV, hVU⟩ :=
    (isClosedMapping_iff_forall_nbhd_preimage_subset hf.continuous).1 hf.2.1 y U hUo hfib
  refine ⟨V, hV, hUfin.subset ?_⟩
  rintro s ⟨z, hzV, x, hxA, hfx⟩
  have hfxV : f x ∈ V := hfx ▸ hzV
  exact ⟨x, hVU hfxV, hxA⟩

end Engelking
