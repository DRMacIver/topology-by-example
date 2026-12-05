import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_19

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.D.nw-weaker-hypothesis. The weight bound of corollary 3.1.20 still holds when
the hypothesis `w(A_s) ≤ m` on the covering sets is weakened to `nw(A_s) ≤ m`: if a compact space
is covered by indexed sets `A s` (`s ∈ S`), each of network weight at most `m`, where `m` is infinite
and `|S| ≤ m`, then the space has weight at most `m`. -/
theorem weight_le_of_isCover_subspace_networkWeight_le {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) {S : Type u} (A : S → Set X) (hA : IsCover A)
    {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) (hS : Cardinal.mk S ≤ m)
    (hnw : ∀ s : S, networkWeight (A s) ≤ m) :
    weight X ≤ m := by
  classical
  -- Each piece `A s` has a network `N s` of cardinality at most `m`.
  have hN : ∀ s : S, ∃ N : Set (Set (A s)), IsNetwork N ∧ Cardinal.mk N ≤ m := by
    intro s
    obtain ⟨N, hNnet, hNcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := A s)
    exact ⟨N, hNnet, by rw [hNcard]; exact hnw s⟩
  choose N hNnet hNcard using hN
  -- The images in `X` of all these network members form a network for `X`:
  -- a neighbourhood of `x` meets some `A s`, and the trace on `A s` is a neighbourhood there.
  let g : (Σ s : S, ↥(N s)) → Set X := fun p => Subtype.val '' p.2.1
  have hNet : IsNetwork (Set.range g) := by
    intro x U hU
    obtain ⟨s, hxs⟩ := isCover_iff_forall_exists.1 hA x
    have hV : IsNbhd (⟨x, hxs⟩ : A s) (Subtype.val ⁻¹' U : Set (A s)) :=
      ⟨hU.1.preimage continuous_subtype_val, hU.2⟩
    obtain ⟨M, hMN, hxM, hsub⟩ := hNnet s ⟨x, hxs⟩ _ hV
    refine ⟨Subtype.val '' M, ⟨⟨s, ⟨M, hMN⟩⟩, rfl⟩, ⟨⟨x, hxs⟩, hxM, rfl⟩, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact hsub hy
  -- Count the network: at most `|S| · m = m`.
  have hcard : Cardinal.mk (Set.range g) ≤ m := by
    calc Cardinal.mk (Set.range g)
        ≤ Cardinal.mk (Σ s : S, ↥(N s)) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun s : S => Cardinal.mk ↥(N s)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : S => m) := Cardinal.sum_le_sum _ _ (fun s => hNcard s)
      _ = Cardinal.mk S * m := Cardinal.sum_const' _ _
      _ ≤ m * m := by gcongr
      _ = m := Cardinal.mul_eq_self hm
  -- For compact spaces, network weight equals weight (book item 3.1.19).
  rw [← networkWeight_eq_weight_of_isCompactSpace hX]
  exact (networkWeight_le_mk hNet).trans hcard

end Engelking
