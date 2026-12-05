import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_19
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.20. If a compact space `X` is covered by indexed sets `A s` (`s ∈ S`) that each
have weight at most `m`, where `m` is infinite and `|S| ≤ m`, then `X` has weight at most `m`. -/
theorem weight_le_of_isCover_subspace_weight_le {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {S : Type u} (A : S → Set X) (hA : IsCover A)
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hS : Cardinal.mk S ≤ m)
    (hw : ∀ s : S, weight (A s) ≤ m) :
    weight X ≤ m := by
  classical
  -- Each subspace `A s` has a base `B s` of cardinality at most `m`.
  have hB : ∀ s : S, ∃ B : Set (Set (A s)), IsBase B ∧ Cardinal.mk B ≤ m :=
    fun s => weight_le_iff.1 (hw s)
  choose B hBbase hBcard using hB
  -- The images in `X` of all these base members form a network for `X`.
  let g : (Σ s : S, ↥(B s)) → Set X := fun p => Subtype.val '' p.2.1
  have hNet : IsNetwork (Set.range g) := by
    intro x U hU
    obtain ⟨s, hxs⟩ := isCover_iff_forall_exists.1 hA x
    have hV : IsOpen (Subtype.val ⁻¹' U : Set (A s)) := hU.1.preimage continuous_subtype_val
    have hmem : (⟨x, hxs⟩ : A s) ∈ (Subtype.val ⁻¹' U : Set (A s)) := hU.2
    obtain ⟨U', hU'B, hxU', hsub⟩ :=
      (isBase_iff_forall_isNbhd.1 (hBbase s)).2 ⟨x, hxs⟩ _ ⟨hV, hmem⟩
    refine ⟨Subtype.val '' U', ⟨⟨s, ⟨U', hU'B⟩⟩, rfl⟩, ⟨⟨x, hxs⟩, hxU', rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hsub hy
  -- Count the network: at most `|S| · m = m`.
  have hcard : Cardinal.mk (Set.range g) ≤ m := by
    calc Cardinal.mk (Set.range g)
        ≤ Cardinal.mk (Σ s : S, ↥(B s)) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun s : S => Cardinal.mk ↥(B s)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : S => m) := Cardinal.sum_le_sum _ _ (fun s => hBcard s)
      _ = Cardinal.mk S * m := Cardinal.sum_const' _ _
      _ ≤ m * m := by gcongr
      _ = m := Cardinal.mul_eq_self hm
  -- For compact spaces, network weight equals weight (book item 3.1.19).
  rw [← networkWeight_eq_weight_of_isCompactSpace hX]
  exact (networkWeight_le_mk hNet).trans hcard

end Engelking
