import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_8.I3_8_5
open Set Topology
namespace Engelking

universe u

/-- Chain relation on an indexed cover: `t` and `s` are linked when `B t` and `B s` meet. The
equivalence closure is the chain relation of the book, and its classes are the sets `S(V_0)`. -/
private def chainSetoid {T X : Type u} [TopologicalSpace X] (B : T → Set X) : Setoid T where
  r := Relation.ReflTransGen (fun t s => (B t ∩ B s).Nonempty)
  iseqv := by
    refine ⟨fun t => Relation.ReflTransGen.refl, fun h => ?_, fun h1 h2 => h1.trans h2⟩
    have : Std.Symm (fun t s : T => (B t ∩ B s).Nonempty) :=
      ⟨fun a b hab => by rwa [Set.inter_comm]⟩
    exact Std.Symm.symm _ _ h

/-- If every member of a family meets only finitely many members, then every chain-reachable index
set is countable (it is a countable union of finite levels). -/
private theorem countable_reachable {T X : Type*} [TopologicalSpace X] (B : T → Set X)
    (hfin : ∀ t, {s | (B t ∩ B s).Nonempty}.Finite) (t0 : T) :
    {t | Relation.ReflTransGen (fun t s => (B t ∩ B s).Nonempty) t0 t}.Countable := by
  classical
  let G : Set T → Set T := fun A => ⋃ t ∈ A, insert t {s | (B t ∩ B s).Nonempty}
  have hG : ∀ A : Set T, A.Finite → (G A).Finite := fun A hA =>
    hA.biUnion fun t _ => (hfin t).insert t
  have hlev : ∀ n : ℕ, (G^[n] {t0}).Finite := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [Function.iterate_succ_apply']; exact hG _ ih
  have key : ∀ t, Relation.ReflTransGen (fun t s => (B t ∩ B s).Nonempty) t0 t →
      ∃ n, t ∈ G^[n] {t0} := by
    intro t h
    induction h with
    | refl => exact ⟨0, rfl⟩
    | tail _ hab ih =>
      obtain ⟨n, hn⟩ := ih
      refine ⟨n + 1, ?_⟩
      rw [Function.iterate_succ_apply']
      exact mem_biUnion hn (mem_insert_of_mem _ hab)
  exact (Set.countable_iUnion fun n => (hlev n).countable).mono
    (fun t ht => mem_iUnion.2 (key t ht))

/-- Engelking 5.1.27. A locally compact paracompact space is the union of a family of pairwise
disjoint closed-and-open subspaces, each of which has the Lindelöf property. The family is indexed
by a type in the universe of `X` (decision D6). -/
theorem exists_disjoint_clopen_lindelof_cover_of_locallyCompact_paracompact
    (X : Type u) [TopologicalSpace X]
    (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    ∃ (ι : Type u) (S : ι → Set X),
      (∀ i, IsClopen (S i)) ∧
      Pairwise (fun i j => Disjoint (S i) (S j)) ∧
      (⋃ i, S i = univ) ∧
      ∀ i, IsLindelofSpace ↥(S i) := by
  obtain ⟨h2, hpar⟩ := isParacompact_iff.1 hpc
  have : T2Space X := h2
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hlc
  have : NormalSpace X := inferInstance
  have : T3Space X := inferInstance
  -- Every point has an open neighbourhood with compact closure.
  have hnb : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure U) := by
    intro x
    obtain ⟨V, hVo, hKV, -, hVc⟩ := exists_open_between_and_isCompact_closure (X := X)
      (K := {x}) (U := univ) isCompact_singleton isOpen_univ (singleton_subset_iff.2 (mem_univ x))
    exact ⟨V, hVo, hKV (mem_singleton x), hVc⟩
  choose U hUo hxU hUc using hnb
  have hUcov : IsOpenCover U := by
    show (⋃ s, U s = univ) ∧ ∀ s, IsOpen (U s)
    exact ⟨eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxU x⟩, hUo⟩
  -- A locally finite open refinement by compactly-closured sets.
  obtain ⟨-, href⟩ := hpc
  obtain ⟨T, B, hBo, hBr, hBlf⟩ := href X U hUcov
  have hBop : ∀ t, IsOpen (B t) := hBo.2
  have hBcov : ⋃ t, B t = univ := hBo.1
  have hlf : LocallyFinite B := locallyFiniteFamily_iff.1 hBlf
  have hBc : ∀ t, IsCompact (closure (B t)) := fun t => by
    obtain ⟨x, hx⟩ := hBr t
    exact (hUc x).of_isClosed_subset isClosed_closure (closure_mono hx)
  have hBfin : ∀ t, {s | (B t ∩ B s).Nonempty}.Finite := by
    intro t
    refine (hlf.finite_nonempty_inter_compact (hBc t)).subset ?_
    rintro s ⟨x, hxt, hxs⟩
    exact ⟨x, hxs, subset_closure hxt⟩
  -- Each component `S(V_0)` is clopen and Lindelöf.
  have hcl : ∀ q : Quotient (chainSetoid B),
      IsClopen (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = q), B t) ∧
      IsLindelofSpace ↥(⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = q), B t) := by
    intro q
    obtain ⟨t0, rfl⟩ := Quotient.exists_rep q
    have hcount : {t : T | Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0}.Countable :=
      (countable_reachable B hBfin t0).mono fun t (ht : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0) => Quotient.exact ht.symm
    have : Countable {t : T // Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0} :=
      hcount.to_subtype
    -- The component equals the union of closures of its members (closures stay in the component).
    have hfeq : (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0),
        B t) = ⋃ (t : {t : T // Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) t0}),
          closure (B t.1) := by
      apply Set.Subset.antisymm
      · intro x hx
        obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨⟨t, ht⟩, subset_closure hxt⟩
      · intro x hx
        obtain ⟨⟨t, ht⟩, hxt⟩ := mem_iUnion.1 hx
        have hxs : x ∈ ⋃ s, B s := by rw [hBcov]; exact mem_univ x
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hxs
        have he : Quotient.mk (chainSetoid B) s = Quotient.mk (chainSetoid B) t :=
          Quotient.sound (Relation.ReflTransGen.single (mem_closure_iff.1 hxt (B s) (hBop s) hxs))
        exact mem_iUnion₂.2 ⟨s, he.trans ht, hxs⟩
    have hlfc : LocallyFinite (fun t : T => closure (B t)) := hlf.closure
    have hclosed : IsClosed (⋃ (t : {t : T // Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0}), closure (B t.1)) :=
      (hlfc.comp_injective Subtype.val_injective).isClosed_iUnion fun _ => isClosed_closure
    have hLind : IsLindelof (⋃ (t : {t : T // Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0}), closure (B t.1)) :=
      isLindelof_iUnion fun t => (hBc t.1).isLindelof
    have hclosedO : IsClosed (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0), B t) := by
      rw [hfeq]; exact hclosed
    have hopenO : IsOpen (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0), B t) :=
      isOpen_iUnion fun t => isOpen_iUnion fun _ => hBop t
    have hLindO : IsLindelof (⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t =
        Quotient.mk (chainSetoid B) t0), B t) := by
      rw [hfeq]; exact hLind
    exact ⟨⟨hclosedO, hopenO⟩, isLindelofSpace_iff_mathlib.2 ⟨inferInstance,
      isLindelof_iff_lindelofSpace.1 hLindO⟩⟩
  refine ⟨Quotient (chainSetoid B),
    fun q => ⋃ (t : T) (_ : Quotient.mk (chainSetoid B) t = q), B t, ?_, ?_, ?_, ?_⟩
  · intro q
    exact (hcl q).1
  · intro i j hij
    dsimp only
    rw [Set.disjoint_left]
    intro x hx hx'
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hx
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx'
    have hts : (B t ∩ B s).Nonempty := ⟨x, hxt, hxs⟩
    have he : Quotient.mk (chainSetoid B) t = Quotient.mk (chainSetoid B) s :=
      Quotient.sound (Relation.ReflTransGen.single hts)
    exact hij (ht.symm.trans (he.trans hs))
  · apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ t, B t := by rw [hBcov]; exact mem_univ x
    obtain ⟨t, ht⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨Quotient.mk (chainSetoid B) t, mem_iUnion₂.2 ⟨t, rfl, ht⟩⟩
  · intro q
    exact (hcl q).2

end Engelking
