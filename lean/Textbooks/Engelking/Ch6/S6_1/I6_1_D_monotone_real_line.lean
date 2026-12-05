import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

-- Item 6.1.D.monotone-real-line has a single claim: a continuous self-map of the real line has all
-- fibres connected if and only if it is nondecreasing or nonincreasing. The book's proof is Exercise
-- 6.1.H, which is outside the formalized scope (decision D2), so the claim is `Cited`.
--
-- That `Cited` proposition already exists in the glossary as `Engelking.Cited.monotone_real_line`
-- (Engelking/Glossary/S6_1.lean), with the statement of the book's claim for continuous `f : ℝ → ℝ`.
-- It is not redeclared here, so this file has no new declarations: the claim is referenced by that
-- glossary name. Any future item that needs the fact takes `Engelking.Cited.monotone_real_line` as a
-- hypothesis.

end Engelking
