import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_10
import Engelking.Ch2.S2_3.I2_3_5

open Set Topology

namespace Engelking

universe u

/-- A basic "piece" of `Set M`: the subsets `t` that agree with a finite pattern `P` of
(point, membership-bit) requirements. -/
private def hmpPiece {M : Type u} (P : Finset (M × Bool)) : Set (Set M) :=
  {t | ∀ p ∈ P, (p.1 ∈ t ↔ p.2 = true)}

open Classical in
/-- A function `Set M → M` determined by a finite list of pieces with values: on a point `t`
take the value of a matching piece, and the default value `c` if no piece contains `t`. -/
private noncomputable def hmpPoint {M : Type u} (c : M)
    (K : Finset (Finset (M × Bool) × M)) : Set M → M :=
  fun t => if h : ∃ p ∈ K, t ∈ hmpPiece p.1 then (Classical.choose h).2 else c

private lemma hmpPoint_eq {M : Type u} (c : M) (K : Finset (Finset (M × Bool) × M))
    (t : Set M) (p : Finset (M × Bool) × M) (hp : p ∈ K) (ht : t ∈ hmpPiece p.1)
    (huniq : ∀ q ∈ K, t ∈ hmpPiece q.1 → q.2 = p.2) : hmpPoint c K t = p.2 := by
  have h : ∃ q ∈ K, t ∈ hmpPiece q.1 := ⟨p, hp, ht⟩
  have hspec := Classical.choose_spec h
  simp only [hmpPoint]
  simp only [h, dite_true]
  exact huniq _ hspec.1 hspec.2

/-- The index family of the construction has cardinality at most that of `M` (for infinite `M`). -/
private lemma hmp_card (M : Type u) [Infinite M] :
    Cardinal.mk (Finset (Finset (M × Bool) × M)) ≤ Cardinal.mk M := by
  have hI : Infinite (Finset (M × Bool)) :=
    Infinite.of_injective (fun x : M => ({(x, true)} : Finset (M × Bool)))
      (fun a b h => (Prod.mk.inj (Finset.singleton_inj.1 h)).1)
  rw [Cardinal.mk_finset_of_infinite]
  have hMinf : Cardinal.aleph0 ≤ Cardinal.mk M := Cardinal.infinite_iff.1 inferInstance
  have h2 : (2 : Cardinal) ≤ Cardinal.mk M :=
    le_trans (le_of_lt (by exact_mod_cast Cardinal.natCast_lt_aleph0 (n := 2))) hMinf
  simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_uzero,
    Cardinal.mk_finset_of_infinite, Cardinal.mk_bool, Cardinal.lift_ofNat]
  calc _ ≤ Cardinal.mk M * Cardinal.mk M * Cardinal.mk M := by gcongr
    _ = Cardinal.mk M := by rw [Cardinal.mul_eq_self hMinf, Cardinal.mul_eq_self hMinf]

/-- Engelking 2.3.15 (Hewitt-Marczewski-Pondiczery). If every factor `X s` of a family indexed by `S`
has density at most `m`, where `m` is an infinite cardinal, and the index set has size at most `2 ^ m`,
then the Tychonoff product `∏ X s` also has density at most `m`. -/
theorem density_pi_le_of_density_le {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hX : ∀ s, density (X s) ≤ m) (hS : Cardinal.mk S ≤ (2 : Cardinal.{u}) ^ m) :
    density (∀ s, X s) ≤ m := by
  classical
  by_cases hall : ∀ s, Nonempty (X s)
  swap
  · -- Some factor is empty, so the product is empty and the empty set is dense in it.
    obtain ⟨s0, hs0⟩ := not_forall.1 hall
    have hempty : IsEmpty (X s0) := not_nonempty_iff.1 hs0
    exact density_le_iff.2 ⟨∅, fun x => (IsEmpty.false (x s0)).elim, by simp⟩
  -- A discrete index set `M` of cardinality `m`; each `X s` is covered by `M` through a dense set.
  obtain ⟨M, hM⟩ : ∃ M : Type u, Cardinal.mk M = m := ⟨m.out, Cardinal.mk_out m⟩
  have : Infinite M := Cardinal.infinite_iff.2 (hM ▸ hm)
  have c : M := Classical.arbitrary M
  -- Dense sets `A s` of cardinality at most `m`.
  choose A hAd hAc using fun s => density_le_iff.1 (hX s)
  have hAne : ∀ s, (A s).Nonempty := fun s => by
    have := hall s
    exact (hAd s).nonempty
  have hι : ∀ s, Nonempty (A s ↪ M) := fun s =>
    (Cardinal.le_def _ _).1 (by rw [hM]; exact hAc s)
  have ι : ∀ s, A s ↪ M := fun s => Classical.choice (hι s)
  -- Maps `g s : M → X s` whose range contains `A s`.
  obtain ⟨g, hg⟩ : ∃ g : ∀ s, M → X s, ∀ s (y : A s), g s (ι s y) = y.1 := by
    refine ⟨fun s m' => have := (hAne s).to_subtype; (Function.invFun (ι s) m').1, fun s y => ?_⟩
    have := (hAne s).to_subtype
    exact congrArg Subtype.val (Function.leftInverse_invFun (ι s).injective y)
  -- Points of `Set M` that are separated by a point of `M`.
  have hsepE : ∀ a b : Set M, a ≠ b → ∃ x : M, (x ∈ a ↔ x ∉ b) := by
    intro a b hab
    by_contra h
    apply hab
    ext x
    by_contra hne
    exact h ⟨x, by tauto⟩
  choose! sep hsep using hsepE
  -- Injection of the index set `S` into the subsets of `M`.
  have hS' : Cardinal.mk S ≤ Cardinal.mk (Set M) := by
    rw [Cardinal.mk_set, hM]
    exact hS
  have e : S ↪ Set M := Classical.choice ((Cardinal.le_def _ _).1 hS')
  -- The candidate dense set.
  obtain ⟨Ψ, hΨ⟩ : ∃ Ψ : Finset (Finset (M × Bool) × M) → ∀ s, X s,
      ∀ K s, Ψ K s = g s (hmpPoint c K (e s)) := ⟨fun K s => g s (hmpPoint c K (e s)), fun _ _ => rfl⟩
  refine density_le_iff.2 ⟨Set.range Ψ, ?_, ?_⟩
  swap
  · exact Cardinal.mk_range_le.trans ((hmp_card M).trans hM.le)
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hxU⟩ := hne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hxU
  -- Choose, for each factor, a point of `A s` (inside `u s` for `s ∈ I`).
  have hpt : ∀ s, ∃ a : X s, a ∈ A s ∧ (s ∈ I → a ∈ u s) := by
    intro s
    by_cases hs : s ∈ I
    · obtain ⟨a, haA, hau⟩ := (hAd s).exists_mem_open (hu s hs).1 ⟨x s, (hu s hs).2⟩
      exact ⟨a, haA, fun _ => hau⟩
    · obtain ⟨a, ha⟩ := hAne s
      exact ⟨a, ha, fun h => absurd h hs⟩
  choose a haA hau using hpt
  obtain ⟨mv, hmv⟩ : ∃ mv : ∀ s, M, ∀ s, g s (mv s) = a s :=
    ⟨fun s => ι s ⟨a s, haA s⟩, fun s => hg s ⟨a s, haA s⟩⟩
  -- Finitely many separating points for the points `e s`, `s ∈ I`.
  obtain ⟨Fp, hFp⟩ : ∃ Fp : Finset M, ∀ s s', s ∈ I → s' ∈ I → sep (e s) (e s') ∈ Fp :=
    ⟨(I ×ˢ I).image (fun p : S × S => sep (e p.1) (e p.2)), fun s s' hs hs' =>
      Finset.mem_image.2 ⟨(s, s'), Finset.mem_product.2 ⟨hs, hs'⟩, rfl⟩⟩
  -- The finite family of pieces determined by `I`.
  obtain ⟨K, hKmem⟩ : ∃ K : Finset (Finset (M × Bool) × M),
      ∀ q, q ∈ K ↔ ∃ s ∈ I, (Fp.image (fun x => (x, decide (x ∈ e s))), mv s) = q :=
    ⟨I.image (fun s => (Fp.image (fun x => (x, decide (x ∈ e s))), mv s)),
      fun q => Finset.mem_image⟩
  have hval : ∀ s ∈ I, hmpPoint c K (e s) = mv s := by
    intro s hs
    have hmem : (Fp.image (fun x => (x, decide (x ∈ e s))), mv s) ∈ K :=
      (hKmem _).2 ⟨s, hs, rfl⟩
    have hpt' : e s ∈ hmpPiece (Fp.image (fun x => (x, decide (x ∈ e s)))) := by
      simp only [hmpPiece, Set.mem_ofPred_eq]
      intro p hp
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hp
      simp
    refine hmpPoint_eq c K (e s) _ hmem hpt' ?_
    intro q hq hqt
    obtain ⟨s', hs', rfl⟩ := (hKmem q).1 hq
    have hss : s' = s := by
      by_contra hne
      have hne' : e s ≠ e s' := fun h => hne (e.injective h).symm
      have h1 := hqt
      simp only [hmpPiece, Set.mem_ofPred_eq] at h1
      have h2 : sep (e s) (e s') ∈ e s ↔ sep (e s) (e s') ∈ e s' := by
        simpa using h1 _ (Finset.mem_image.2 ⟨sep (e s) (e s'), hFp s s' hs hs', rfl⟩)
      have h3 := hsep _ _ hne'
      tauto
    subst hss
    rfl
  have hmemPi : Ψ K ∈ (I : Set S).pi u := by
    intro s hs
    rw [hΨ K s, hval s hs, hmv s]
    exact hau s hs
  exact ⟨Ψ K, hsub hmemPi, ⟨K, rfl⟩⟩

end Engelking
